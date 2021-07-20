From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] robotframework: Add unit tests and optional dependencies
Date: Tue, 20 Jul 2021 12:26:45 +0000
Message-ID: <96873.rc673074743@nixpkgs.nixlore.dev>
In-Reply-To: <96873.patch.b7bf2d51bef6@nixpkgs.nixlore.dev>
References: <96873@nixpkgs.nixlore.dev> <96873.patch.b7bf2d51bef6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96873#discussion_r673074743
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/robotframework/default.nix b/pkgs/development/python-modules/robotframework/default.nix
> @@ -11,6 +13,8 @@ buildPythonPackage rec {
>      sha256 = "1wqz7szbq2g3kkm7frwik4jb5m7517306sz8nxx8hxaw4n6y1i5d";
>    };
>  
> +  propagatedBuildInputs = [ tkinter xmlschema docutils pygments pyyaml enum34 enum-compat pillow lxml ];

please gate enum43 like ``lib.optional (pythonOlder "3.4") enum34``.
