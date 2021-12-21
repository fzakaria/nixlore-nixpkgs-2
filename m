From: "antifuchs" <antifuchs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Navidrome: fails to connect to last.fm with DNS lookup failures
Date: Tue, 21 Dec 2021 11:32:50 +0000
Message-ID: <151550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/151550
X-GitHub-Login: antifuchs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

I'm trying to connect navidrome to last.fm, and it fails in a way that makes me suspect the non-cgo DNS lookup method that haunts other golang tools, as well:
```
time="2021-12-21T11:06:12Z" level=error msg="Could not fetch LastFM session key" error="Get \"https://ws.audioscrobbler.com/2.0/?api_key=<xxx>&api_sig=<xxx>&format=json&method=auth.getSession&token=<xxx>\": dial tcp: lookup ws.audioscrobbler.com on [::1]:53: read udp [::1]:55341->[::1]:53: read: connection refused" requestId=bonnetmaker/daMWUeL5JW-000657 token=<xxx> userId=<xxx>
```
I am not running a DNS server locally, nor are the various DNS resolution knobs set to `[::1]:53`. I'm able to resolve `ws.audioscrobbler.com` on the machine running navidrome on the commandline.

### Steps To Reproduce
Steps to reproduce the behavior:
1. install navidrome
2. visit `<navidrome_install_url>/app/#/personal` and select "Scrobble to last.fm"
3. on last.fm, login with your account & select "connect app".
4. error message is displayed in the browser, and the above message is logged by navidrome.

### Expected behavior

navidrome should be able to resolve `ws.audioscrobbler.com`.

### Additional context

I have two suspicions:

* One is that this might be a "pure go" dns resolution problem: https://github.com/golang/go/issues/21906 seems to be a classic of the genre
* The other is that there is some systemd isolation knob that's turned on in the navidrome service.

### Notify maintainers

@aciceri

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.77, NixOS, 22.05 (Quokka)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.4`
 - channels(root): `"nixos-20.09.2331.7d57790bc12"`
 - nixpkgs: `/nix/store/4g24bds0a05p0vj87jzp3v4yy9nywpf2-source`
```
Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute: navidrome
# a list of nixos modules affected by the problem
module: services.navidrome
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/151550
