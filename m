From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] poetry-plugin-up: init at 0.2.1
Date: Tue, 17 Jan 2023 13:11:46 +0000
Message-ID: <211231.rc1072190286@nixpkgs.nixlore.dev>
In-Reply-To: <211231.rc1072169519@nixpkgs.nixlore.dev>
References: <211231@nixpkgs.nixlore.dev> <211231.rc1072169519@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211231#discussion_r1072190286
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -16383,6 +16383,8 @@ with pkgs;
>  
>    poetry = callPackage ../tools/package-management/poetry { };
>  
> +  poetry-plugin-up = callPackage ../tools/package-management/poetry-plugin-up { };

It is. We can ensure that plugins use the same Python package set in two ways: the `plugins` argument becomes a function that is passed `python.pkgs` (see home-assistant) and plugins are packaged in `python3Packages`, or plugins live in `poetry.plugins` where they're automatically built with the correct Python package set.
