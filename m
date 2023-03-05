From: "a12l" <a12l@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [tor-browser] Proxy server refusing connections
Date: Sun, 05 Mar 2023 22:48:10 +0000
Message-ID: <219750.c1455232252@nixpkgs.nixlore.dev>
In-Reply-To: <219750@nixpkgs.nixlore.dev>
References: <219750@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/219750#issuecomment-1455232252
X-GitHub-Login: a12l
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > When you try to visit a website after being shown the big red error message your get the error message
> 
> The red error message indicates that Tor cannot find the tor socket. Everything else is bound to not work unless it goes over the normal internet.
> 
> Please see [#205463 (comment)](https://github.com/NixOS/nixpkgs/pull/205463#issuecomment-1345749870) and [#205463 (comment)](https://github.com/NixOS/nixpkgs/pull/205463#issuecomment-1436064480) for the underlying problem and please check if the firefox setting points to the right socket file.

```console
$ ls  /run/user/1000/
bus  dbus-1  dconf  env-vars  podman  pulse  ssh-agent  systemd  Tor

$ ls  /run/user/1000/Tor/
[empty]
```

I tested to set `network.proxy.socks` to  `/run/user/1000/Tor/`, but that didn't help.
