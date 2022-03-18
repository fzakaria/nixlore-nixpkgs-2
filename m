From: "tfmoraes" <tfmoraes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wxwidgets: fix building 3.1 on darwin
Date: Fri, 18 Mar 2022 22:03:53 +0000
Message-ID: <163335.rc830375820@nixpkgs.nixlore.dev>
In-Reply-To: <163335.patch.b22a1d153080@nixpkgs.nixlore.dev>
References: <163335@nixpkgs.nixlore.dev> <163335.patch.b22a1d153080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163335#discussion_r830375820
X-GitHub-Login: tfmoraes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -20682,7 +20682,10 @@ with pkgs;
>  
>    wxmac = callPackage ../development/libraries/wxwidgets/wxmac30.nix { };
>  
> -  wxGTK31 = callPackage ../development/libraries/wxwidgets/wxGTK31.nix { };
> +  wxGTK31 = callPackage ../development/libraries/wxwidgets/wxGTK31.nix {
> +    withGtk2 = true;

it should be withGTK2 = false,  the idea is to compile with GTK 3.
