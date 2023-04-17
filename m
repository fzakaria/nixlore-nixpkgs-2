From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] mlterm: Add support for many build configuration variables
Date: Mon, 17 Apr 2023 12:35:25 +0000
Message-ID: <226218.rc1168621368@nixpkgs.nixlore.dev>
In-Reply-To: <226218.patch.52016d5cf70b@nixpkgs.nixlore.dev>
References: <226218@nixpkgs.nixlore.dev> <226218.patch.52016d5cf70b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226218#discussion_r1168621368
X-GitHub-Login: Atemu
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

Cairo is on by default. You'd want to disable the legacy ones, right?

```suggestion
    typeEnginesChoices = {
      xcore = false;
      xfg = false;
    };
```
