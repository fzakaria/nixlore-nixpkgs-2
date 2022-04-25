From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.dropbox: Clean up package and enable more tests
Date: Mon, 25 Apr 2022 17:15:17 +0000
Message-ID: <170289.rc857854184@nixpkgs.nixlore.dev>
In-Reply-To: <170289.rc857852110@nixpkgs.nixlore.dev>
References: <170289@nixpkgs.nixlore.dev> <170289.rc857852110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170289#discussion_r857854184
X-GitHub-Login: thiagokokada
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

I would still leave a comment here at least pointing to the issue, just for context in the future.
