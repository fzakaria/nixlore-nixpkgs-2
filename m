From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/no-x-libs: add more replacements
Date: Sun, 04 Dec 2022 12:48:36 +0000
Message-ID: <204287.rc1038964932@nixpkgs.nixlore.dev>
In-Reply-To: <204287.rc1038935853@nixpkgs.nixlore.dev>
References: <204287@nixpkgs.nixlore.dev> <204287.rc1038935853@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204287#discussion_r1038964932
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -7512,7 +7512,8 @@ with pkgs;
>      inherit (darwin.apple_sdk.frameworks) ApplicationServices;
>    };
>  
> -  graphviz-nox = graphviz.override {
> +  graphviz-nox = callPackage ../tools/graphics/graphviz {
> +    inherit (darwin.apple_sdk.frameworks) ApplicationServices;

That will cause infinite recursion
