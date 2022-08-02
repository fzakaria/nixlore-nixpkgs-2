From: "Misterio77" <Misterio77@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: get system type from pkgs instance
Date: Tue, 02 Aug 2022 13:20:46 +0000
Message-ID: <182983.c1202544236@nixpkgs.nixlore.dev>
In-Reply-To: <182983@nixpkgs.nixlore.dev>
References: <182983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182983#issuecomment-1202544236
X-GitHub-Login: Misterio77
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the clarifications!

I was avoiding inlining `modules` in `nixosSystem`, but `{ nixpkgs = { inherit pkgs; }; }` does not look bad at all.

Do you think it makes sense to still merge this PR, at least until `pkgs` is deprecated?

With #177012, maybe `system` could also fallback to `null` when `builtins.currentSystem` is not available (as to avoid having to set `system = null` on the flake)?

The two could be combined into something like:
```nix
system ? pkgs.system or builtins.currentSystem or null
```
