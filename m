From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opencolorio: fix build on darwin x86_64
Date: Sun, 11 Sep 2022 18:46:06 +0000
Message-ID: <190805.rc967871248@nixpkgs.nixlore.dev>
In-Reply-To: <190805.rc967867049@nixpkgs.nixlore.dev>
References: <190805@nixpkgs.nixlore.dev> <190805.rc967867049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190805#discussion_r967871248
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -20871,8 +20871,8 @@ with pkgs;
>  
>    openldap = callPackage ../development/libraries/openldap { };
>  
> -  opencolorio = callPackage ../development/libraries/opencolorio {
> -    inherit (darwin.apple_sdk.frameworks) Carbon GLUT Cocoa;
> +  opencolorio = darwin.apple_sdk_11_0.callPackage ../development/libraries/opencolorio {

See other uses in `all-packages.nix` - apparently yes.
