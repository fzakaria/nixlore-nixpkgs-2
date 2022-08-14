From: "dansteeves68" <dansteeves68@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build apache-airflow fails on macOS with 22.05 and python3
Date: Sun, 14 Aug 2022 13:00:11 +0000
Message-ID: <186649.c1214370370@nixpkgs.nixlore.dev>
In-Reply-To: <186649@nixpkgs.nixlore.dev>
References: <186649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/186649#issuecomment-1214370370
X-GitHub-Login: dansteeves68
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Different failure with unstable:
```
➜ nix-shell -I nixpkgs=channel:nixos-unstable --argstr v 3
these 14 derivations will be built:
  /nix/store/6qvjr39zy8ifdd9fiy6zyabzil6awnrb-python3.10-pyopenssl-22.0.0.drv
  /nix/store/mqhxsw7m9zgqyp8c9pkpfj644vlqyqvj-python3.10-trustme-0.9.0.drv
  /nix/store/ipqc8piq4il1fh1qyxp9h377slm69qkm-python3.10-anyio-3.5.0.drv
  /nix/store/ig911cp25wffkn2akakpa4g5cvs0yad8-python3.10-httpcore-0.15.0.drv
  /nix/store/0d94r4p1cmr3d9wijahdgdb66gzls0z3-python3.10-httpx-0.23.0.drv
  /nix/store/x17lri9n845i3bxhmxqb1nnc21f2g3ll-offline.drv
  /nix/store/zj8cp9zlym2sk1f0db952355nq9f2kki-airflow-frontend-modules-2.1.1rc1.drv
  /nix/store/zl3vby7b97rd2zs8y0mvx33393gfair8-source.drv
  /nix/store/hp98jbk7gq9gw4ljd4zn13raxjymlfiw-airflow-frontend.drv
  /nix/store/7ag9qga7c4yf1964yhcs6bqpsr65v5vj-Flask-AppBuilder-4.1.3.tar.gz.drv
  /nix/store/vby1gcq6hy8p0sjkz6lyr9y8jizp2rlq-flask-appbuilder-wtf3.patch.drv
  /nix/store/rx6hnln3p6br7axji3dwcywx9v6drjfx-python3.10-flask-appbuilder-4.1.3.drv
  /nix/store/60r4y7qb8pv1izr5cs6vd8pk9xl2b3f8-python3.10-apache-airflow-2.3.3.drv
  /nix/store/3g79npaspgj2vf116zxhhlwc3hb70mv4-python3-3.10.5-env.drv
these 6 paths will be fetched (0.26 MiB download, 1.40 MiB unpacked):
  /nix/store/51awh3dhjm198smk516qmzywmw7ila95-python3.10-openapi-spec-validator-0.4.0
  /nix/store/ik279isgi0n4qpv2lwb76cxz30i4yzxd-python3.10-prance-0.21.8.0
  /nix/store/jyqn8a8pnpgrg3pzzfr7gmd7gjwi6kc6-python3.10-jsonschema-4.7.2
  /nix/store/krhvz18yp4swccrg46lw5lwhgz8xyklv-python3.10-apispec-5.2.2
  /nix/store/pnf6maxiabjjwnjlqmhfb524a23dbfkz-python3.10-tenacity-8.0.1
  /nix/store/pz5w2fhdrrlkd7jp8xk1d9qpmhi32bya-python3.10-openapi-schema-validator-0.3.0
copying path '/nix/store/jyqn8a8pnpgrg3pzzfr7gmd7gjwi6kc6-python3.10-jsonschema-4.7.2' from 'https://cache.nixos.org'...
copying path '/nix/store/pnf6maxiabjjwnjlqmhfb524a23dbfkz-python3.10-tenacity-8.0.1' from 'https://cache.nixos.org'...
copying path '/nix/store/ik279isgi0n4qpv2lwb76cxz30i4yzxd-python3.10-prance-0.21.8.0' from 'https://cache.nixos.org'...
building '/nix/store/7ag9qga7c4yf1964yhcs6bqpsr65v5vj-Flask-AppBuilder-4.1.3.tar.gz.drv'...
building '/nix/store/vby1gcq6hy8p0sjkz6lyr9y8jizp2rlq-flask-appbuilder-wtf3.patch.drv'...
building '/nix/store/zl3vby7b97rd2zs8y0mvx33393gfair8-source.drv'...
building '/nix/store/6qvjr39zy8ifdd9fiy6zyabzil6awnrb-python3.10-pyopenssl-22.0.0.drv'...
building '/nix/store/x17lri9n845i3bxhmxqb1nnc21f2g3ll-offline.drv'...
copying path '/nix/store/pz5w2fhdrrlkd7jp8xk1d9qpmhi32bya-python3.10-openapi-schema-validator-0.3.0' from 'https://cache.nixos.org'...
copying path '/nix/store/krhvz18yp4swccrg46lw5lwhgz8xyklv-python3.10-apispec-5.2.2' from 'https://cache.nixos.org'...
copying path '/nix/store/51awh3dhjm198smk516qmzywmw7ila95-python3.10-openapi-spec-validator-0.4.0' from 'https://cache.nixos.org'...
Sourcing python-remove-tests-dir-hook
Sourcing python-catch-conflicts-hook.sh
Sourcing python-remove-bin-bytecode-hook.sh
Sourcing setuptools-build-hook
Using setuptoolsBuildPhase
Using setuptoolsShellHook
Sourcing pip-install-hook
Using pipInstallPhase
Sourcing python-imports-check-hook.sh
Using pythonImportsCheckPhase
Sourcing python-namespaces-hook
unpacking sources
unpacking source archive /nix/store/lhllx6w4ac08is7hlm18bgrf75nshvww-pyOpenSSL-22.0.0.tar.gz
source root is pyOpenSSL-22.0.0
setting SOURCE_DATE_EPOCH to timestamp 1643486971 of file pyOpenSSL-22.0.0/setup.cfg
patching sources
updateAutotoolsGnuConfigScriptsPhase
configuring

trying https://github.com/apache/airflow/archive/refs/tags/2.3.3.tar.gz
no configure script, doing nothing
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
building
Executing setuptoolsBuildPhase

trying https://github.com/dpgaspar/Flask-AppBuilder/commit/bccb3d719cd3ceb872fe74a9ab304d74664fbf43.patch

trying https://files.pythonhosted.org/packages/source/F/Flask-AppBuilder/Flask-AppBuilder-4.1.3.tar.gz
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
100  2327  100  2327    0     0  11216      0 --:--:-- --:--:-- --:--:-- 11241
error: hash mismatch in fixed-output derivation '/nix/store/vby1gcq6hy8p0sjkz6lyr9y8jizp2rlq-flask-appbuilder-wtf3.patch.drv':
         specified: sha256-8NaTr0RcnsVik/AB4g8QL+FkcRlgkkASFe8fXIvFt/A=
            got:    sha256-24mlS3HIs77wKOlwdHah5oks31OOmCBHmcafZT2ITOc=
error: 1 dependencies of derivation '/nix/store/rx6hnln3p6br7axji3dwcywx9v6drjfx-python3.10-flask-appbuilder-4.1.3.drv' failed to build
error: 1 dependencies of derivation '/nix/store/3g79npaspgj2vf116zxhhlwc3hb70mv4-python3-3.10.5-env.drv' failed to build
```
