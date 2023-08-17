From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] textual-paint: init at 0.1.0
Date: Thu, 17 Aug 2023 13:32:25 +0000
Message-ID: <249623.rc1297228757@nixpkgs.nixlore.dev>
In-Reply-To: <249623.rc1296624564@nixpkgs.nixlore.dev>
References: <249623@nixpkgs.nixlore.dev> <249623.rc1296624564@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249623#discussion_r1297228757
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/textual-paint/default.nix b/pkgs/applications/graphics/textual-paint/default.nix
> @@ -0,0 +1,79 @@
> [...]
> +, fetchpatch
> +}:
> +
> +let
> +  python = python3.override {
> +    packageOverrides = _: super: {
> +      pillow = super.pillow.overridePythonAttrs rec {
> +        version = "9.5.0";

I wouldn't put it in this PR, since it is already fairly large, also the package you are working on seems to work after relaxing the required version, but textual-paint doesn't.
