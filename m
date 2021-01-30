From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: tailscale doesn't work when cross-compiled (for armv6/raspi0)
Date: Sat, 30 Jan 2021 04:06:31 +0000
Message-ID: <111251.c770153119@nixpkgs.nixlore.dev>
In-Reply-To: <111251@nixpkgs.nixlore.dev>
References: <111251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/111251#issuecomment-770153119
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the fast response @danderson. This is by no means a pressing issue, it was more to see if I could, than because I desperately need to. 

Anyway, as I had thought, it looks related to the wrapper. If I copy over `tailscaled`, it's a wrapper:
```
/tmp/tailscaled: a /nix/store/dskh7v2h3ly3kdkfk3xmjlqql1zr0hnw-bash-4.4-p23/bin/bash -e script, ASCII text executable
```

And if I look at the interpreter, it's the wrong bash:
```
/tmp/bash: ELF 64-bit LSB executable, x86-64, version 1 (SYSV), dynamically linked, interpreter /nix/store/m0xa5bz7vw7p43wi0jppvvi3c9vgqvp7-glibc-2.32-25/lib/ld-linux-x86-64.so.2, for GNU/Linux 2.6.32, not stripped
```

And if I run the real `tailscaled` manually, it at least starts up fine:
```
"/nix/store/z13kx5i55z15jr4l71hmrrp2h3nrsayz-tailscale-1.4.0-armv6l-unknown-linux-gnueabihf/bin/.tailscaled-wrapped"
logtail started
Program starting: v1.4.0, Go 1.15.7: []string{"/nix/store/z13kx5i55z15jr4l71hmrrp2h3nrsayz-tailscale-1.4.0-armv6l-unknown-linux-gnueabihf/bin/.tailscaled-wrapped"}
LogID: e8ce86fa70797dbc57394ea835aba440de7050164a967ecdddebaf2aa7f5f6a7
logpolicy: using UserCacheDir, "/home/cole/.cache/Tailscale"
logpolicy.Read /home/cole/.cache/Tailscale/tailscaled.log.conf: open /home/cole/.cache/Tailscale/tailscaled.log.conf: no such file or directory
--state is required

```
