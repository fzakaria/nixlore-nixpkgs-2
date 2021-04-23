From: "austinbutler" <austinbutler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.notify-py: fix build on Darwin
Date: Fri, 23 Apr 2021 04:26:40 +0000
Message-ID: <120289.rc618929464@nixpkgs.nixlore.dev>
In-Reply-To: <120289.rc618927128@nixpkgs.nixlore.dev>
References: <120289@nixpkgs.nixlore.dev> <120289.rc618927128@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120289#discussion_r618929464
X-GitHub-Login: austinbutler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/notify-py/default.nix b/pkgs/development/python-modules/notify-py/default.nix
> @@ -12,22 +13,27 @@ buildPythonPackage rec {
> [...]
>  
> -  propagatedBuildInputs = [ alsaUtils libnotify loguru which ];
> +  propagatedBuildInputs = [ loguru which ]
> +    ++ lib.optionals stdenv.isLinux [ alsaUtils libnotify ];
>  
> -  checkInputs = [ alsaUtils libnotify pytest which ];
> +  checkInputs = [ pytest which ]
> +    ++ lib.optionals stdenv.isLinux [ alsaUtils libnotify ];

If I do this the tests actually fail.

```
E           notifypy.exceptions.BinaryNotFound: Unable to find required notify-send. Please check if it's installed.
```
