From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages: reduce black usage to make updates easier
Date: Wed, 30 Mar 2022 13:59:20 +0000
Message-ID: <166260.rc838579632@nixpkgs.nixlore.dev>
In-Reply-To: <166260.patch.fc5af8ec19f9@nixpkgs.nixlore.dev>
References: <166260@nixpkgs.nixlore.dev> <166260.patch.fc5af8ec19f9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166260#discussion_r838579632
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ipython/default.nix b/pkgs/development/python-modules/ipython/default.nix
> @@ -37,13 +36,17 @@ buildPythonPackage rec {
>      sha256 = "sha256-QsI+kLLequYxJmiF3hZWpRehZz1+HbV+jrOku2zVzhs=";
>    };
>  
> +  postPatch = ''
> +    substituteInPlace setup.cfg \
> +      --replace "black" ""

Thats a bit to broad. Let me fix that.
