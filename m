From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libresolv: fix build on aarch64-darwin
Date: Fri, 26 Nov 2021 08:02:56 +0000
Message-ID: <147453.rc757294794@nixpkgs.nixlore.dev>
In-Reply-To: <147453.patch.a42a04fadd59@nixpkgs.nixlore.dev>
References: <147453@nixpkgs.nixlore.dev> <147453.patch.a42a04fadd59@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147453#discussion_r757294794
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/darwin/apple-source-releases/default.nix b/pkgs/os-specific/darwin/apple-source-releases/default.nix
> @@ -238,7 +238,7 @@ let
>  
>  in
>  
> -developerToolsPackages_11_3_1 // macosPackages_11_0_1 // {
> +developerToolsPackages_11_3_1 // macosPackages_11_0_1 // rec {

Relying on `rec` prevents you from being able to properly propagate overrides
