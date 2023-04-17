From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] mlterm: Add support for many build configuration variables
Date: Mon, 17 Apr 2023 15:54:52 +0000
Message-ID: <226218.rc1168947337@nixpkgs.nixlore.dev>
In-Reply-To: <226218.rc1168621368@nixpkgs.nixlore.dev>
References: <226218@nixpkgs.nixlore.dev> <226218.rc1168621368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226218#discussion_r1168947337
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -2566,8 +2566,15 @@ with pkgs;
> [...]
> +  mlterm = callPackage ../applications/terminal-emulators/mlterm { };
> +  mlterm-wayland = mlterm.override {
> +    guiChoices = {
> +      wayland = true;
> +    };
> +    typeEnginesChoices = {
> +      cairo = true;
> +    };

Had no idea `xcore` is considered legacy, good to know. Disabled it.
