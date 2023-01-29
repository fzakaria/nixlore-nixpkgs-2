From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.hypothesis: run tests
Date: Sun, 29 Jan 2023 08:24:38 +0000
Message-ID: <181518.rc1089897633@nixpkgs.nixlore.dev>
In-Reply-To: <181518.rc1089699446@nixpkgs.nixlore.dev>
References: <181518@nixpkgs.nixlore.dev> <181518.rc1089699446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181518#discussion_r1089897633
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/hypothesis/default.nix b/pkgs/development/python-modules/hypothesis/default.nix
> @@ -4,59 +4,69 @@
> [...]
> +    preCheck = ''
> +      rm tox.ini
> +    '';
>  
> -  pythonImportsCheck = [
> -    "hypothesis"
> -  ];
> +    passthru.tests.hypothesisWithTests = self.overrideAttrs (_: {

It does mean when overriding you also need to pass in the overridden hypothesis.
