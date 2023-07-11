From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kitty: 0.28.1 -> 0.29.0
Date: Tue, 11 Jul 2023 21:19:17 +0000
Message-ID: <242896.rc1260293812@nixpkgs.nixlore.dev>
In-Reply-To: <242896.rc1260185337@nixpkgs.nixlore.dev>
References: <242896@nixpkgs.nixlore.dev> <242896.rc1260185337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242896#discussion_r1260293812
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/terminal-emulators/kitty/default.nix b/pkgs/applications/terminal-emulators/kitty/default.nix
> @@ -100,10 +100,12 @@ buildPythonApplication rec {
> [...]
>    GOFLAGS = "-trimpath";
>  
> +  # allow for both overrideAttrs and vendorHash updating
>    goModules = (buildGoModule {
>      pname = "kitty-go-modules";
>      inherit src vendorHash version;
>    }).go-modules;
> +  go-modules = goModules;

Thanks, I like that.
