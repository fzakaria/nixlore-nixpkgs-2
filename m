From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] flake: fix `lib.trivial.version` when used from a flake
Date: Mon, 30 Oct 2023 14:16:02 +0000
Message-ID: <257100.rc1376294179@nixpkgs.nixlore.dev>
In-Reply-To: <257100.rc1352070580@nixpkgs.nixlore.dev>
References: <257100@nixpkgs.nixlore.dev> <257100.rc1352070580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257100#discussion_r1376294179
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

Is the naming OK and the fact that you'd have to apply this manually when doing `import inputs.nixpkgs` @roberth? Also, anything else to discuss / fix? :)
