From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] Mathematica: refactored
Date: Wed, 11 May 2022 11:09:28 +0000
Message-ID: <172136.rc870171429@nixpkgs.nixlore.dev>
In-Reply-To: <172136.rc867821738@nixpkgs.nixlore.dev>
References: <172136@nixpkgs.nixlore.dev> <172136.rc867821738@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172136#discussion_r870171429
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/math/mathematica/default.nix b/pkgs/applications/science/math/mathematica/default.nix
> @@ -34,139 +42,101 @@
>  , xkeyboard_config
>  , xorg
>  , zlib
> +# settings and optional packages
> +, cudaSupport ? false
> +, cudaPackages ? null

> `cudaPackages` can be left out, and in that case, it should be `null`.

I support @SuperSandro2000 on this one, if someone wishes to disable cuda support, they can `.override {cudaPackages = null;};` by themselves.
