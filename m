From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kitty: 0.28.1 -> 0.29.0
Date: Tue, 11 Jul 2023 21:19:03 +0000
Message-ID: <242896.rc1260293626@nixpkgs.nixlore.dev>
In-Reply-To: <242896.rc1260185225@nixpkgs.nixlore.dev>
References: <242896@nixpkgs.nixlore.dev> <242896.rc1260185225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242896#discussion_r1260293626
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/terminal-emulators/kitty/default.nix b/pkgs/applications/terminal-emulators/kitty/default.nix
> @@ -100,10 +100,12 @@ buildPythonApplication rec {
>    CGO_ENABLED = 0;
>    GOFLAGS = "-trimpath";
>  
> +  # allow for both overrideAttrs and vendorHash updating
>    goModules = (buildGoModule {
>      pname = "kitty-go-modules";
>      inherit src vendorHash version;

I made this change, but also moved `goModules` up by the source so it's easier to see if someone wants to override it.
