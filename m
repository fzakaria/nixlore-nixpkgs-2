From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] grass: fix build on aarch64-darwin
Date: Tue, 11 Oct 2022 00:12:21 +0000
Message-ID: <195173.rc991714882@nixpkgs.nixlore.dev>
In-Reply-To: <195173@nixpkgs.nixlore.dev>
References: <195173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195173#discussion_r991714882
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -26624,7 +26624,9 @@ with pkgs;
>  
>    dcw-gmt = callPackage ../applications/gis/gmt/dcw.nix { };
>  
> -  grass = callPackage ../applications/gis/grass { };
> +  grass = callPackage ../applications/gis/grass {
> +    inherit (darwin) libiconv;

We don't need that inherit here
