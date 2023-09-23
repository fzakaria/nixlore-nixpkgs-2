From: "mxmlnkn" <mxmlnkn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] ratarmount: init at 0.14.0
Date: Sat, 23 Sep 2023 10:24:12 +0000
Message-ID: <253711.rc1334961143@nixpkgs.nixlore.dev>
In-Reply-To: <253711.rc1333656487@nixpkgs.nixlore.dev>
References: <253711@nixpkgs.nixlore.dev> <253711.rc1333656487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253711#discussion_r1334961143
X-GitHub-Login: mxmlnkn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/indexed-bzip2/default.nix b/pkgs/development/python-modules/indexed-bzip2/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +  version = "1.5.0";
> +  format = "setuptools";
> +
> +  disabled = !isPy3k;
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "b4a7fda1d69d7d0650609cfffef598a5e07df59f152e0fa110fbdf1075e07673";

This new hash format seems to have the downside that it cannot be simply copy-pasted from PyPI anymore. `echo 564393eae729a6fba0ed6964dc5a47d1a4aeabedd3b486a6453bb859a4f9c499 | xxd -r -p | base64` seems to work for conversion.
