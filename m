From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] phpactor: init at 2023.01.21
Date: Fri, 07 Apr 2023 09:26:02 +0000
Message-ID: <225054.rc1160576763@nixpkgs.nixlore.dev>
In-Reply-To: <225054.rc1160402640@nixpkgs.nixlore.dev>
References: <225054@nixpkgs.nixlore.dev> <225054.rc1160402640@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225054#discussion_r1160576763
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -16755,6 +16755,7 @@ with pkgs;
>    php80Extensions = recurseIntoAttrs php80.extensions;
>    php80Packages = recurseIntoAttrs php80.packages;
>  
> +  phpactor = callPackage ../development/tools/phpactor { composer = phpPackages.composer; };

Or maybe use `php.packages.composer` inside the derivation? That way you will hopefully not to deal with splicing explicitly and it will fit better with https://github.com/NixOS/nixpkgs/issues/204303.
