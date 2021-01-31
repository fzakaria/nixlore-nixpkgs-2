From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.panflute: init at 2.0.5
Date: Sun, 31 Jan 2021 13:04:47 +0000
Message-ID: <111463.rc567423277@nixpkgs.nixlore.dev>
In-Reply-To: <111463.patch.09fba7eb38d7@nixpkgs.nixlore.dev>
References: <111463@nixpkgs.nixlore.dev> <111463.patch.09fba7eb38d7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111463#discussion_r567423277
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/panflute/default.nix b/pkgs/development/python-modules/panflute/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +, python3Packages
> +, fetchPypi
> +, click
> +, pyyaml
> +}:
> +
> +let
> +  inherit (python3Packages) buildPythonPackage isPy3k;

Since this is included from `pkgs/top-level/python-packages.nix`, it is already using a `callPackage` with the python scope. So you can just take these as inputs directly.
