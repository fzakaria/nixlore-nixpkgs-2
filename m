From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] flake.nix: inject Nixpkgs revision into `lib`
Date: Tue, 11 Jul 2023 19:52:01 +0000
Message-ID: <242732.rc1260210642@nixpkgs.nixlore.dev>
In-Reply-To: <242732.rc1259574921@nixpkgs.nixlore.dev>
References: <242732@nixpkgs.nixlore.dev> <242732.rc1259574921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242732#discussion_r1260210642
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/flake.nix b/flake.nix
> @@ -9,24 +9,27 @@
> [...]
>  
>        forAllSystems = lib.genAttrs lib.systems.flakeExposed;
>      in
>      {
>        lib = lib.extend (final: prev: {
> -
> -        nixos = import ./nixos/lib { lib = final; };
> +        nixos = import ./nixos/lib { lib = prev; };

Another option would be to just use `//` here rather than another `.extend`? As far as I can tell they're just being added as exported convenience attributes rather than really extending the Nixpkgs `lib` in any meaningful way.
