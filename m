From: "vojta001" <vojta001@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos-container: fix show-ip command to support IPv6 addresses
Date: Mon, 01 Feb 2021 09:59:51 +0000
Message-ID: <111530.c770732205@nixpkgs.nixlore.dev>
In-Reply-To: <111530@nixpkgs.nixlore.dev>
References: <111530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111530#issuecomment-770732205
X-GitHub-Login: vojta001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, that might be me using the configuration wrong.

I use declarative containers like this:
```
  containers.foobar = {
    autoStart = true;
    privateNetwork = true;
    hostAddress = ipv6Prefix + "::1";
    localAddress = ipv6Prefix + "::2";
    config = { config, pkgs, ... }:
    …
```

and `boot.kernel.sysctl."net.ipv6.conf.all.forwarding" = 1;` in the host.

It has been working just fine so far except `nixos-container show-ip foobar`.
