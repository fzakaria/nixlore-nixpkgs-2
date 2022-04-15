From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] checkov: 2.0.1034 -> 2.0.1065
Date: Fri, 15 Apr 2022 07:43:38 +0000
Message-ID: <168710.rc851121802@nixpkgs.nixlore.dev>
In-Reply-To: <168710.rc850826628@nixpkgs.nixlore.dev>
References: <168710@nixpkgs.nixlore.dev> <168710.rc850826628@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168710#discussion_r851121802
X-GitHub-Login: fabaff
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

With 2.2.0 I'm no longer able to get the test to pass with `pytestCheckHook`. Not sure if it's a path issue or something else. I will re-check with the next release.
