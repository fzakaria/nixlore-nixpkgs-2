From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tinygo: 0.16.0 -> 0.21.0
Date: Mon, 22 Nov 2021 13:35:29 +0000
Message-ID: <141212.rc754284840@nixpkgs.nixlore.dev>
In-Reply-To: <141212.rc754211545@nixpkgs.nixlore.dev>
References: <141212@nixpkgs.nixlore.dev> <141212.rc754211545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141212#discussion_r754284840
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/tinygo/default.nix b/pkgs/development/compilers/tinygo/default.nix
> @@ -1,64 +1,74 @@
> [...]
> +  subPackages = [ "." ];
>  
>    doCheck = false;
>  
> -  prePatch = ''
> +  # We need to set GOROOT to import and compile
> +  # standard go libraries with tinygo
> +  allowGoReference = true;

We would need to hardcode the go path there which probably counts as a go reference.
