From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] flake: fix `lib.trivial.version` when used from a flake
Date: Sun, 10 Dec 2023 12:27:51 +0000
Message-ID: <257100.rc1421741366@nixpkgs.nixlore.dev>
In-Reply-To: <257100.rc1421683926@nixpkgs.nixlore.dev>
References: <257100@nixpkgs.nixlore.dev> <257100.rc1421683926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257100#discussion_r1421741366
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/flake.nix b/flake.nix
> @@ -9,24 +9,23 @@
> [...]
> +      lib = (import ./lib).extend libVersionInfoOverlay;
>  
>        forAllSystems = lib.genAttrs lib.systems.flakeExposed;
>      in
>      {
> +      overlays.setLibVersionInfo = final: prev: {
> +        lib = prev.lib.extend libVersionInfoOverlay;
> +      };

Fine for me, done.
