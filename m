From: "thefloweringash" <thefloweringash@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] darwin (Big Sur): tbd based stdenv
Date: Thu, 24 Sep 2020 09:18:16 +0000
Message-ID: <98541.rc494164726@nixpkgs.nixlore.dev>
In-Reply-To: <98541.rc493480731@nixpkgs.nixlore.dev>
References: <98541@nixpkgs.nixlore.dev> <98541.rc493480731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98541#discussion_r494164726
X-GitHub-Login: thefloweringash
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/darwin-packages.nix b/pkgs/top-level/darwin-packages.nix
> @@ -41,6 +41,8 @@ in
>  
>    DarwinTools = callPackage ../os-specific/darwin/DarwinTools { };
>  
> +  darwin-stubs = callPackage ../os-specific/darwin/darwin-stubs { };

This way makes it easy to provide to various libraries and does make debugging slightly easier in that you can `nix-build -A darwin.darwin-stubs`. Did you have another mechanism in mind? I can imagine like treating them a bit like bootstrap tools and only propagating them in the stdenv definition.
