From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python310Packages.twisted: adopt, run tests
Date: Mon, 09 May 2022 01:28:00 +0000
Message-ID: <171890.rc867575026@nixpkgs.nixlore.dev>
In-Reply-To: <171890.rc867568457@nixpkgs.nixlore.dev>
References: <171890@nixpkgs.nixlore.dev> <171890.rc867568457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171890#discussion_r867575026
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/twisted/default.nix b/pkgs/development/python-modules/twisted/default.nix
> @@ -1,54 +1,153 @@
> [...]
> +    export SOURCE_DATE_EPOCH=315532800
> +    export PATH=$out/bin:$PATH
> +    ${python.interpreter} -m twisted.trial -j$NIX_BUILD_CORES twisted
>    '';
> -  # Tests require network
> -  doCheck = false;
> +
> +  passthru.tests = {

This makes sure that downstream packages are not broken on updates.
