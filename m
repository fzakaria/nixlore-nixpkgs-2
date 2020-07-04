From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vulnix: 1.9.4 -> 1.9.6
Date: Sat, 04 Jul 2020 14:45:58 +0000
Message-ID: <92001.rc449778960@nixpkgs.nixlore.dev>
In-Reply-To: <92001.patch.9c81792dbe31@nixpkgs.nixlore.dev>
References: <92001@nixpkgs.nixlore.dev> <92001.patch.9c81792dbe31@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92001#discussion_r449778960
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/vulnix/default.nix b/pkgs/tools/security/vulnix/default.nix
> @@ -19,6 +23,9 @@ python3Packages.buildPythonApplication rec {
>      pytest-flake8
>    ];
>  
> +  # indirect dependency ZConfig (from ZODB) does not support Python 3.8
> +  disabled = python3Packages.pythonAtLeast "3.8";
> +

this shouldn't be necessary, instead, zconfig should be marked as disabled, and that will propagate to this package
