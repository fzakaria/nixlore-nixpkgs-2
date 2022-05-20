From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python310Packages.xmltodict: 0.12.0 -> 0.13.0
Date: Fri, 20 May 2022 21:01:27 +0000
Message-ID: <173766.rc878543269@nixpkgs.nixlore.dev>
In-Reply-To: <173766.patch.c381b1baa591@nixpkgs.nixlore.dev>
References: <173766@nixpkgs.nixlore.dev> <173766.patch.c381b1baa591@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173766#discussion_r878543269
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/sopel/default.nix b/pkgs/development/python-modules/sopel/default.nix
> @@ -33,15 +39,17 @@ buildPythonPackage rec {
>      xmltodict
>    ];
>  
> -  # remove once https://github.com/sopel-irc/sopel/pull/1653 lands
> +  checkInputs = [
> +    pytestCheckHook
> +  ];

Why did you move that? The position before was better.
