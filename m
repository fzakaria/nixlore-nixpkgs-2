From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python310Packages.twisted: adopt, run tests
Date: Mon, 09 May 2022 18:38:11 +0000
Message-ID: <171890.rc868311825@nixpkgs.nixlore.dev>
In-Reply-To: <171890.rc867568457@nixpkgs.nixlore.dev>
References: <171890@nixpkgs.nixlore.dev> <171890.rc867568457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171890#discussion_r868311825
X-GitHub-Login: risicle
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

@exarkun see #168407 for an explanation.

It's still a slightly experimental approach to testing heavily depended packages but if we find it causes problems we can always abandon the idea.
