From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nixpkgs: make `nixpkgs.config` mergeable
Date: Fri, 07 Oct 2022 09:32:05 +0000
Message-ID: <194207.c1271352812@nixpkgs.nixlore.dev>
In-Reply-To: <194207@nixpkgs.nixlore.dev>
References: <194207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194207#issuecomment-1271352812
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OK, I played around with it a little bit more: importing `pkgs/top-level/config.nix` is actually a nice idea because then we also have defined nixpkgs config-options inside the manual.

However:
* We cannot use `lazyAttrsOf raw` here: this would break definitions such as `virtualbox.enableExtensionPack` being defined multiple times (once with `false` and once with `mkForce true` for instance).
* I tried to use `lib.types.anything` instead to restore the merging-behavior in `config.nix`, but then we have the same problem with `packageOverrides` which can only defined once unless the module system "decides" how it will be merged together. Would it be okay to you to implement it (with tests) in `pkgs/top-level/config.nix` or do you have a nicer idea?
