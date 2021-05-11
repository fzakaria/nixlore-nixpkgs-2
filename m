From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] darwin packages: Get ready for cross
Date: Tue, 11 May 2021 04:10:49 +0000
Message-ID: <122527.rc629832329@nixpkgs.nixlore.dev>
In-Reply-To: <122527.patch.7bba32a069ae@nixpkgs.nixlore.dev>
References: <122527@nixpkgs.nixlore.dev> <122527.patch.7bba32a069ae@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122527#discussion_r629832329
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/darwin/apple-source-releases/default.nix b/pkgs/os-specific/darwin/apple-source-releases/default.nix
> @@ -220,17 +220,22 @@ let
>    macosPackages_11_0_1 = import ./macos-11.0.1.nix { inherit applePackage'; };
>    developerToolsPackages_11_3_1 = import ./developer-tools-11.3.1.nix { inherit applePackage'; };
>  
> -  applePackage' = namePath: version: sdkName: sha256:
> +  applePackage'_ = stdenv: namePath: version: sdkName: sha256:

Probably don't need to introduce a function that we only call once
