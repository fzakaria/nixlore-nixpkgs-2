From: "drewrisinger" <drewrisinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] checkov: 2.0.1034 -> 2.0.1065
Date: Thu, 14 Apr 2022 21:33:45 +0000
Message-ID: <168710.rc850826628@nixpkgs.nixlore.dev>
In-Reply-To: <168710.patch.375b0b5d72a8@nixpkgs.nixlore.dev>
References: <168710@nixpkgs.nixlore.dev> <168710.patch.375b0b5d72a8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168710#discussion_r850826628
X-GitHub-Login: drewrisinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/cyclonedx-python-lib/default.nix b/pkgs/development/python-modules/cyclonedx-python-lib/default.nix
> @@ -46,13 +47,21 @@ buildPythonPackage rec {
> [...]
>  
> + checkPhase = ''
> +   runHook preCheck
> +   # Tests require network access
> +   rm tests/test_output_json.py
> +   ${python.interpreter} -m unittest discover -s tests -v
> +   runHook postCheck
> + '';

Why python unittest vs pytest? pytest should run unittest tests OK.
