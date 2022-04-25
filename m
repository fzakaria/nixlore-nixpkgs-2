From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.dropbox: Clean up package and enable more tests
Date: Mon, 25 Apr 2022 21:01:06 +0000
Message-ID: <170289.rc858025087@nixpkgs.nixlore.dev>
In-Reply-To: <170289.rc857852110@nixpkgs.nixlore.dev>
References: <170289@nixpkgs.nixlore.dev> <170289.rc857852110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170289#discussion_r858025087
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/dropbox/default.nix b/pkgs/development/python-modules/dropbox/default.nix
> @@ -39,6 +39,8 @@ buildPythonPackage rec {
>    postPatch = ''
>      substituteInPlace setup.py \
>        --replace "'pytest-runner == 5.2.0'," ""
> +    substituteInPlace dropbox/dropbox_client.py \
> +      --replace "__version__ = '0.0.0'" "__version__ = '${version}'"

Package was fixed upstream but the same tag/version was re-used so I updated the hash instead to get the latest. This fixes `maestral` and friends (again).
