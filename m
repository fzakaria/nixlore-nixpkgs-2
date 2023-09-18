From: "bcdarwin" <bcdarwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.skorch: 0.14.0 -> 0.15.0
Date: Mon, 18 Sep 2023 01:18:35 +0000
Message-ID: <255709.rc1328184134@nixpkgs.nixlore.dev>
In-Reply-To: <255709.patch.9ea632eadd87@nixpkgs.nixlore.dev>
References: <255709@nixpkgs.nixlore.dev> <255709.patch.9ea632eadd87@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255709#discussion_r1328184134
X-GitHub-Login: bcdarwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/skorch/default.nix b/pkgs/development/python-modules/skorch/default.nix
> @@ -41,6 +59,10 @@ buildPythonPackage rec {
>    ] ++ lib.optionals stdenv.isDarwin [
>      # there is a problem with the compiler selection
>      "test_fit_and_predict_with_compile"
> +  ] ++ lib.optionals (python.pythonVersion == "3.11") [

May as well use `pythonOlder` rather than `python` here I believe
