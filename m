From: "erikarvstedt" <erikarvstedt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.thefuzz: init at 0.19.0
Date: Thu, 05 Jan 2023 09:11:48 +0000
Message-ID: <209085.rc1062254231@nixpkgs.nixlore.dev>
In-Reply-To: <209085.rc1061878746@nixpkgs.nixlore.dev>
References: <209085@nixpkgs.nixlore.dev> <209085.rc1061878746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209085#discussion_r1062254231
X-GitHub-Login: erikarvstedt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/thefuzz/default.nix b/pkgs/development/python-modules/thefuzz/default.nix
> @@ -0,0 +1,21 @@
> [...]
> +  version = "0.19.0";
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    hash = "sha256-b3Em2y8silQhKwXjp0DkX0KRxJfXXSB1Fyj2Nbt0qj0=";
> +  };
> +
> +  propagatedBuildInputs = [ python-Levenshtein ];

@sumnerevans, see section 17.27.2.3.2 in the [nixpkgs manual](https://nixos.org/manual/nixpkgs/stable/#reference).

@fabaff, python-levenshtein (a C extension only depending on libc and CPython) works on all platforms and all major Python implementations (CPython, PyPy).
Practically all users might want to enable it but may miss it when shipped as an optional dependency (e.g. when just calling `python3.withPackages (ps: [ ps.python-levenshtein ])`). I think it makes sense to enable it by default.
In fuzzywuzzy (the previous version of this package), this was also an extra dependency and I enabled it by default.
