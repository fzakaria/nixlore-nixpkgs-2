From: "knl" <knl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wxwidgets: fix building 3.1 on darwin
Date: Tue, 22 Mar 2022 16:19:26 +0000
Message-ID: <163335.rc832372962@nixpkgs.nixlore.dev>
In-Reply-To: <163335.rc830375820@nixpkgs.nixlore.dev>
References: <163335@nixpkgs.nixlore.dev> <163335.rc830375820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163335#discussion_r832372962
X-GitHub-Login: knl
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

The default in `wxGTK31.nix` is `withGtk2 ? true`. I changed it so that on darwin it's gtk3.
