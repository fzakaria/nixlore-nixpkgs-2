From: "vikanezrimaya" <vikanezrimaya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nix-daemon: fix sandbox-paths option
Date: Tue, 25 May 2021 11:22:53 +0000
Message-ID: <123970.c847785981@nixpkgs.nixlore.dev>
In-Reply-To: <123970@nixpkgs.nixlore.dev>
References: <123970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123970#issuecomment-847785981
X-GitHub-Login: vikanezrimaya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I know why it broke everything. Because I rushed the first part of the fix and forgot the second part, which was buried inside of my configuration that restored the default value of `sandbox-paths`. I am very sorry for that, but I'm glad the disaster was averted (or more like re-verted! :wink:)

By the way, here's a one-liner that should've been included there to fix the aforementioned problem:
```nix
{...}: { nix.sandboxPaths = ["/bin/sh=${pkgs.busybox-sandbox-shell}/bin/busybox"]; }
```
