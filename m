From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.dropbox: Clean up package and enable more tests
Date: Mon, 25 Apr 2022 17:12:37 +0000
Message-ID: <170289.rc857852110@nixpkgs.nixlore.dev>
In-Reply-To: <170289.patch.2f39155ad40b@nixpkgs.nixlore.dev>
References: <170289@nixpkgs.nixlore.dev> <170289.patch.2f39155ad40b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170289#discussion_r857852110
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

Should we report this error upstream?

Also, it is safe to assume this was a mistake right? Probably add a comment here to remove it on next release (or at least check if necessary).
