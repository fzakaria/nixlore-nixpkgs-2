From: "delroth" <delroth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: transmission-remote torrent upload does not work with a daemon running on ARMv8
Date: Sat, 02 Oct 2021 02:42:30 +0000
Message-ID: <140225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/140225
X-GitHub-Login: delroth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

This is a regression from 37134b6072dd01e55f12a8c3a501f7969398a808 / #134007 (cc @angustrau). It breaks fairly basic functionality: if running a transmission-daemon on ARMv8, torrents cannot be added using transmission-remote. Adding torrents by URL or by torrent upload via the web interface or using transmission-remote from before #134007 works (both daemon + remote needs to be past #134007).

I have extensive debugging notes below, but I believe it's basically caused by latent bugs and hacks in libb64 that used to cancel each other and don't anymore now that we've switched to a systemwide v1.2 build.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Run a transmission daemon with #134007 on an ARMv8 host.
2. Attempt to transmission-remote -a foo.torrent, where transmission-remote is built with #134007.
3. Note the server reporting an error: `invalid or corrupt torrent file`

### Expected behavior

The torrent gets properly remote-added.

### Additional context

I spent my night debugging this and it's such a weird issue that really I'm just filing this bug report to document the fact that computers were a mistake and everything is broken. TL;DR: we need to bump libb64 to something less antique than 1.2.

Apparently, libb64 which is used by Transmission to encode/decode base64 (which is how .torrent files are sent over the JSON-RPC interface) has a bug which causes it to not properly roundtrip on ARMv8. I discovered this by taking some simple example code for libb64 and running it on my ARMv8 host:
```
[nix-shell:/tmp]# curl https://raw.githubusercontent.com/libb64/libb64/master/examples/c-example1.c -o ex1.c
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100  2850  100  2850    0     0  54807      0 --:--:-- --:--:-- --:--:-- 54807

[nix-shell:/tmp]# gcc -o ex1 ex1.c /nix/store/rpfckcnwn8z02s606jkirngshq6h6ldv-libb64-1.2/lib/libb64.a

[nix-shell:/tmp]# ./ex1
encoded: aGVsbG8gd29ybGQ=
decoded: hello world>
ex1: ex1.c:101: main: Assertion `strcmp(input, decoded) == 0' failed.
Aborted (core dumped)
```
(Note: this same roundtrip test passes on amd64.)

Now, if all b64 decodes were broken it's likely someone would have noticed (transmission-daemon would be broken in many different ways, including the auth token for the RPC layer not being properly decode-able). It turns out that the roundtrip issue on ARMv8 is caused by having "invalid" characters in the base64 input. libb64 1.2 should normally be ignoring these spurious invalid characters. On ARMv8, it fails to do so properly. But, as it turns out, libb64 also consistently generates base64 encodings that include spurious characters: it adds a `\n` every 72 chars in the b64 output, as well as a final `\n` at the end of the encoding.

We can actually verify that without the spurious `\n` libb64 manages to decode payloads, and transmission accepts our remote torrent submission:
```
$ curl -X POST http://localhost:9091/transmission/rpc/ -H "Authorization: Basic $auth" -H "X-Transmission-Session-Id: $sess" -d @payload.txt
{"arguments":{},"result":"invalid or corrupt torrent file","tag":8}

$ sed -i 's/\\n//g' payload.txt

$ curl -X POST http://localhost:9091/transmission/rpc/ -H "Authorization: Basic $auth" -H "X-Transmission-Session-Id: $sess" -d @payload.txt
{"arguments":{"torrent-duplicate":{"hashString":"<snip>","id":<snip>,"name":"<snip>"}},"result":"success","tag":8}
```
Ok, so the \n are the problem. Why did #134007 break this though? Is NixOS shipping an older version of libb64 than Transmission bundles?

Turns out, no, not really. But for some unfathomable reason, the libb64 copy vendored with Transmission contains a patch which stops the encoding side of things from adding the `\n` that break the decoder on ARMv8: https://github.com/transmission/libb64/commit/8456a5b5c99ef4544a2ed8e8f20a2fb673dd4192 . !@#$. I suspect this is entirely accidental and not at all related to the issue I've uncovered here, someone might have just tried to save some network bytes... but they ended up hiding this bug by pure luck.

#134007 un-vendored libb64 by providing a system-wide alternative. This ended up removing the vendored patch which strips `\n` from the encoding. In turn, this triggered the latent ARMv8-specific bug in libb64 1.2 caused by the `\n` in the base64 encoded string. Breaking my torrent uploads with transmission-remote.

Now, as it turns out, it looks like there is a semi-maintained fork of libb64 on GitHub: https://github.com/libb64/libb64 . According to repology, nobody major except Gentoo has switched to this upstream. But it includes some interesting patches like https://github.com/libb64/libb64/commit/843e22cb7d9a93e0857987574c88b795e4c813a0 which claims to be "adding ARM compatibility", and which I've confirmed fixes the roundtrip problem with `\n`. I suspect the correct solution to this whole mess is to just upgrade nixpkgs libb64 to v2.0.0.1 on that new upstream.

### Notify maintainers

cc @astsmtl @vcunat @wizeman for transmission, and nobody for libb64 because of course it has no maintainer in nixpkgs :-)

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/140225
