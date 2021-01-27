From: "jskrzypek" <jskrzypek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] pythonPackages.apache-airflow: 1.10.5 -> 1.10.14
Date: Wed, 27 Jan 2021 00:40:02 +0000
Message-ID: <106696.rc564936878@nixpkgs.nixlore.dev>
In-Reply-To: <106696.patch.b63c13e73126@nixpkgs.nixlore.dev>
References: <106696@nixpkgs.nixlore.dev> <106696.patch.b63c13e73126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106696#discussion_r564936878
X-GitHub-Login: jskrzypek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/apache-airflow/default.nix b/pkgs/development/python-modules/apache-airflow/default.nix
> @@ -102,94 +101,136 @@ buildPythonPackage rec {
> [...]
> +    substituteInPlace airflow/settings.py \
> +      --replace "from pendulum import Pendulum" "from pendulum import DateTime as Pendulum"
> +    substituteInPlace tests/core/test_core.py \
> +      --replace "from pendulum import utcnow" "import pendulum; import functools; utcnow = functools.partial(pendulum.now, 'UTC')"
> 
> -    substituteInPlace tests/core.py \
> -      --replace "/bin/bash" "${stdenv.shell}"
> +    # --replace "from pendulum import utcnow" "from datetime import datetime as _dt; utcnow = _dt.utcnow"

I think it would be better to provide a second, separate, `pendulum_1` derivation on `pythonPackages`, and put this patch behind an overridable option... there are lots of bits of Airflow that import pendulum so using pendulum 2 might be the wrong approach here, see https://github.com/apache/airflow/search?q=pendulum

Here's a working override that can point to what's needed for a pendulum_1 derivation:

```nix
        pendulum = pythonSuper.pendulum.overridePythonAttrs (oldAttrs: rec {
          inherit (oldAttrs) pname;
          version = "1.4.4";
          name = "${pname}-${version}";
          src = fetchPypi {
            inherit pname version;
            sha256 = "0p5c7klnfjw8f63x258rzbhnl1p0hn83lqdnhhblps950k5m47k0";
          };

          propagatedBuildInputs = oldAttrs.propagatedBuildInputs
            ++ (with pythonSelf; [ tzlocal ]);
        });
```
