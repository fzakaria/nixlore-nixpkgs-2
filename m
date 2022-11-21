From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] subunit, python310Packages.subunit: 1.4.0 -> 1.4.2
Date: Mon, 21 Nov 2022 01:24:04 +0000
Message-ID: <201890.rc1027395845@nixpkgs.nixlore.dev>
In-Reply-To: <201890.patch.89987638fa59@nixpkgs.nixlore.dev>
References: <201890@nixpkgs.nixlore.dev> <201890.patch.89987638fa59@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201890#discussion_r1027395845
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/subunit/default.nix b/pkgs/development/python-modules/subunit/default.nix
> @@ -10,29 +10,43 @@
> [...]
> +
>      pytest python/subunit \
>        --ignore=python/subunit/tests/test_{output_filter,test_protocol{,2}}.py
> -  '';
>  
> -  postPatch = ''
> -    sed -i 's/version=VERSION/version="${subunit.version}"/' setup.py
> +    runHook postCheck

Please adopt to pytestCheckHook
