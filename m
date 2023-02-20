From: "eliandoran" <eliandoran@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] keepassxc: fix build on Darwin, fix test timeout
Date: Mon, 20 Feb 2023 20:09:23 +0000
Message-ID: <217000.rc1112291329@nixpkgs.nixlore.dev>
In-Reply-To: <217000.rc1112283968@nixpkgs.nixlore.dev>
References: <217000@nixpkgs.nixlore.dev> <217000.rc1112283968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217000#discussion_r1112291329
X-GitHub-Login: eliandoran
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -29266,7 +29266,10 @@ with pkgs;
>  
>    keepassx = callPackage ../applications/misc/keepassx { };
>    keepassx2 = callPackage ../applications/misc/keepassx/2.0.nix { };
> -  keepassxc = libsForQt5.callPackage ../applications/misc/keepassx/community.nix { };
> +  keepassxc = libsForQt5.callPackage ../applications/misc/keepassx/community.nix {
> +    inherit (darwin.apple_sdk_11_0.frameworks) LocalAuthentication;

@turion , agreed. Probably a repository-wide change will be made when a new SDK will come along, since multiple packages are using the same pattern. I'm not aware of any other solution than using SDK 11 to avoid the build errors.
