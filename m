From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] flake: fix `lib.trivial.version` when used from a flake
Date: Tue, 10 Oct 2023 12:20:24 +0000
Message-ID: <257100.rc1352351070@nixpkgs.nixlore.dev>
In-Reply-To: <257100.rc1352070580@nixpkgs.nixlore.dev>
References: <257100@nixpkgs.nixlore.dev> <257100.rc1352070580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257100#discussion_r1352351070
X-GitHub-Login: Ma27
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

Fixed the naming of the overlay.

Won't resolve though until we're aligned on how to deal with `import inputs.nixpkgs`.
