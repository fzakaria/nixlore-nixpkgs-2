From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] mod_python: 3.5.0 -> unstable-2022-10-18, mod_wsgi2: remove, mod_wsgi: refactor derivation
Date: Sat, 24 Dec 2022 11:10:58 +0000
Message-ID: <207464.rc1056798278@nixpkgs.nixlore.dev>
In-Reply-To: <207464.rc1056716818@nixpkgs.nixlore.dev>
References: <207464@nixpkgs.nixlore.dev> <207464.rc1056716818@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207464#discussion_r1056798278
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -23709,9 +23709,8 @@ with pkgs;
>  
>      mod_tile = callPackage ../servers/http/apache-modules/mod_tile { };
>  
> -    mod_wsgi  = self.mod_wsgi2;
> -    mod_wsgi2 = callPackage ../servers/http/apache-modules/mod_wsgi { python = python2; ncurses = null; };
> -    mod_wsgi3 = callPackage ../servers/http/apache-modules/mod_wsgi { python = python3; };
> +    mod_wsgi  = self.mod_wsgi3;
> +    mod_wsgi3 = callPackage ../servers/http/apache-modules/mod_wsgi { };

Done.

Also had to move the `throw` back to `all-packages`, since `apacheHttpdPackages` attrset is defined there.
