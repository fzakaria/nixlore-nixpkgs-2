From: "turion" <turion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] keepassxc: fix build on Darwin, fix test timeout
Date: Mon, 20 Feb 2023 20:13:19 +0000
Message-ID: <217000.rc1112293115@nixpkgs.nixlore.dev>
In-Reply-To: <217000.rc1112283601@nixpkgs.nixlore.dev>
References: <217000@nixpkgs.nixlore.dev> <217000.rc1112283601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217000#discussion_r1112293115
X-GitHub-Login: turion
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
> +    stdenv = if stdenv.isDarwin then darwin.apple_sdk_11_0.stdenv else stdenv;
> +  };

Maybe there is a difference between overriding `libsForQt5.callPackage` and `callPackage`, but if there is I don't know it.

Ok, then let's keep it consistent and hope that whoever will update the SDK eventually will also remember to search for that code :sweat_smile:
