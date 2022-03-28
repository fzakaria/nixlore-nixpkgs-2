From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gdal: enable tests
Date: Mon, 28 Mar 2022 14:39:41 +0000
Message-ID: <166012.rc836507742@nixpkgs.nixlore.dev>
In-Reply-To: <166012.patch.e52d6c1260e3@nixpkgs.nixlore.dev>
References: <166012@nixpkgs.nixlore.dev> <166012.patch.e52d6c1260e3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166012#discussion_r836507742
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/gdal/default.nix b/pkgs/development/libraries/gdal/default.nix
> @@ -86,6 +86,41 @@ stdenv.mkDerivation rec {
> [...]
> +    pushd ../autotest
> +    # something has made files here read-only by this point
> +    chmod -R u+w .
> +
> +    export HOME=$(mktemp -d)
> +    export PYTHONPATH="$out/${pythonPackages.python.sitePackages}:$PYTHONPATH"
> +  '';
> +  installCheckInputs = with pythonPackages; [

Is that still python2?
