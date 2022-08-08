From: "rrix" <rrix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] watchfiles: substitute version for distinfo
Date: Mon, 08 Aug 2022 20:18:42 +0000
Message-ID: <178900.rc940628811@nixpkgs.nixlore.dev>
In-Reply-To: <178900.rc906666380@nixpkgs.nixlore.dev>
References: <178900@nixpkgs.nixlore.dev> <178900.rc906666380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178900#discussion_r940628811
X-GitHub-Login: rrix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/watchfiles/default.nix b/pkgs/development/python-modules/watchfiles/default.nix
> @@ -60,6 +60,10 @@ buildPythonPackage rec {
>      cd tests
>    '';
>  
> +  postUnpack = ''
> +    substituteInPlace source/watchfiles/version.py --replace "VERSION = '0.0.dev0'" "VERSION = '${version}'"

it's actually worse now for this because Cargo.lock has to be updated when this version is changed with substituteInPlace... https://github.com/samuelcolvin/watchfiles/blob/main/.github/workflows/ci.yml#L198

      - name: set package version
        run: python .github/set_version.py
        if: "startsWith(github.ref, 'refs/tags/')"

      - name: Sync Cargo.lock
        run: cargo update -p watchfiles_rust_notify
        if: "startsWith(github.ref, 'refs/tags/')"
