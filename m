From: "YoshiRulz" <YoshiRulz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mathics: init at 1.1.1
Date: Wed, 23 Nov 2022 14:44:32 +0000
Message-ID: <107652.c1325181791@nixpkgs.nixlore.dev>
In-Reply-To: <107652@nixpkgs.nixlore.dev>
References: <107652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107652#issuecomment-1325181791
X-GitHub-Login: YoshiRulz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'd love for you to revisit this. I tried to package Mathics 5.0.2 in an overlay, but it crashes on startup with:
```
[...]
  File "/nix/store/l9nqch01gipc4aypkc4n2nvlvjxvcqpi-mathics-5.0.2/lib/python3.9/site-packages/mathics/core/parser/parser.py", line 147, in parse_p
    return method(token)
  File "/nix/store/l9nqch01gipc4aypkc4n2nvlvjxvcqpi-mathics-5.0.2/lib/python3.9/site-packages/mathics/core/parser/parser.py", line 296, in p_RawLeftBrace
    self.expect("RawRightBrace")
  File "/nix/store/l9nqch01gipc4aypkc4n2nvlvjxvcqpi-mathics-5.0.2/lib/python3.9/site-packages/mathics/core/parser/parser.py", line 93, in expect
    raise InvalidSyntaxError()
mathics_scanner.errors.InvalidSyntaxError
```
```nix
final: prev: let
	recordclass = prev.python3Packages.buildPythonPackage rec {
		pname = "recordclass";
		version = "0.18.0.1";
		src = prev.python3Packages.fetchPypi {
			inherit pname version;
			sha256 = "sha256-8HZ6bcWzgRgHTsWv11lt0EpsyZKJT0DuzfS1hzFc5GU=";
		};
		doCheck = false;
	};
	mathicsScanner = prev.python3Packages.buildPythonPackage {
		pname = "mathics-scanner";
		version = "1.2.4";
		src = prev.fetchFromGitHub {
			owner = "Mathics3";
			repo = "mathics-scanner";
			rev = "1.2.4";
			hash = "sha256-ZdkIvoINbw6MXXOqHy4XKGyOuvDVyWsYufRv2XU+DFg=";
		};
		propagatedBuildInputs = builtins.attrValues {
			inherit (final.python3Packages) chardet click pyyaml;
		};
		doCheck = false;
	};
in {
	mathics = let
		deps = builtins.attrValues {
			inherit (final.python3Packages) dateutil llvmlite numpy palettable pint requests setuptools sympy;
			inherit mathicsScanner recordclass;
		};
		pythonEnv = final.python.withPackages (p: deps);
	in prev.python3Packages.buildPythonApplication {
		pname = "mathics";
		version = "5.0.2";
		src = prev.fetchFromGitHub {
			owner = "Mathics3";
			repo = "mathics-core";
			rev = "5.0.2";
			hash = "sha256-EnRrI44dD+tYh+RpCzx2q77cU5aoUFi/ETEqQmBxBF0=";
		};
		propagatedBuildInputs = deps;
		doCheck = false;
		meta = {
			description = "FOSS Mathematica clone";
			homepage = "https://mathics.github.io/";
			license = prev.lib.licenses.gpl3Only;
		};
	};
}
```
