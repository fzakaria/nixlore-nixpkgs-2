From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] fishPlugins: create scope and add some plugins
Date: Thu, 31 Dec 2020 20:51:35 +0000
Message-ID: <107834.rc550689072@nixpkgs.nixlore.dev>
In-Reply-To: <107834.patch.d94921db12d9@nixpkgs.nixlore.dev>
References: <107834@nixpkgs.nixlore.dev> <107834.patch.d94921db12d9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107834#discussion_r550689072
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -8744,7 +8744,7 @@ in
>  
>    fish = callPackage ../shells/fish { };
>  
> -  fish-foreign-env = callPackage ../shells/fish/fish-foreign-env { };
> +  fishPlugins = recurseIntoAttrs (callPackage ../misc/fish-plugins { });

I think this should go into a new `shells/fish/plugins` directory rather than `misc/fish-plugins`.
