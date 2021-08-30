From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.rstcheck: init at 3.3.1
Date: Mon, 30 Aug 2021 18:10:53 +0000
Message-ID: <136209.rc698699852@nixpkgs.nixlore.dev>
In-Reply-To: <136209@nixpkgs.nixlore.dev>
References: <136209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136209#discussion_r698699852
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -8525,6 +8525,8 @@ with pkgs;
>  
>    rst2html5 = callPackage ../tools/text/rst2html5 { };
>  
> +  rstcheck = python3Packages.callPackage ../development/python-modules/rstcheck { };

Add it to `python-packages.nix` and use `rstcheck = with python3Packages; toPythonApplication rstcheck;` here.
