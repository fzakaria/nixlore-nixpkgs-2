From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] flake: fix `lib.trivial.version` when used from a flake
Date: Tue, 10 Oct 2023 10:01:01 +0000
Message-ID: <257100.rc1352070580@nixpkgs.nixlore.dev>
In-Reply-To: <257100.patch.b96ba988d670@nixpkgs.nixlore.dev>
References: <257100@nixpkgs.nixlore.dev> <257100.patch.b96ba988d670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257100#discussion_r1352070580
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/flake.nix b/flake.nix
> @@ -9,24 +9,31 @@
> [...]
> +      };
>  
>        forAllSystems = lib.genAttrs lib.systems.flakeExposed;
>      in
>      {
> +      overlays.default = final: prev: {
> +        lib = prev.lib.extend libVersionInfoOverlay;
> +      };

Not sure if this should be exposed, and if so, I don't know about `default` - maybe `setLibVersion`? Shouldn't this always be pre-applied? Users shouldn't have to care about this.
I guess `import nixpkgsFlake { }` will not work like that, so we should provide an alternative, such as `nixpkgsFlake.pkgs { }`.
