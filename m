From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.ibis-framework: install with poetry
Date: Tue, 15 Feb 2022 13:08:33 +0000
Message-ID: <160132.rc806812408@nixpkgs.nixlore.dev>
In-Reply-To: <160132.patch.eb75da8945e1@nixpkgs.nixlore.dev>
References: <160132@nixpkgs.nixlore.dev> <160132.patch.eb75da8945e1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160132#discussion_r806812408
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ibis-framework/default.nix b/pkgs/development/python-modules/ibis-framework/default.nix
> @@ -78,6 +81,7 @@ buildPythonPackage rec {
>      tables
>      toolz
>    ] ++ lib.optionals (pythonOlder "3.8") [
> +    # TODO: remove when ibis 3.0.0 is released

you could use version comparison for this. That way it will be automatically excluded after 3.0.0 and whenever we notice it we can clean it up
