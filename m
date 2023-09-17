From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.skorch: 0.14.0 -> 0.15.0
Date: Sun, 17 Sep 2023 20:49:22 +0000
Message-ID: <255709.rc1328142963@nixpkgs.nixlore.dev>
In-Reply-To: <255709.rc1328134225@nixpkgs.nixlore.dev>
References: <255709@nixpkgs.nixlore.dev> <255709.rc1328134225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255709#discussion_r1328142963
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/skorch/default.nix b/pkgs/development/python-modules/skorch/default.nix
> @@ -41,6 +59,9 @@ buildPythonPackage rec {
>    ] ++ lib.optionals stdenv.isDarwin [
>      # there is a problem with the compiler selection
>      "test_fit_and_predict_with_compile"
> +  ] ++ lib.optionals (python.pythonVersion == "3.11") [
> +    # Python 3.11+ not yet supported for torch.compile

This is the error returned when running the test. I added a reference to the relevant lines upstream.
