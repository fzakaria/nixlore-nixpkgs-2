From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python2Packages.pymysql: reinit at 0.10.1
Date: Sun, 16 May 2021 23:08:50 +0000
Message-ID: <123300.c841891229@nixpkgs.nixlore.dev>
In-Reply-To: <123300@nixpkgs.nixlore.dev>
References: <123300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123300#issuecomment-841891229
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FWIW: I tried migrating trac to Python 3, alas:

```
❯ nix-build -A trac
these derivations will be built:
  /nix/store/6vgrp15i34sc6p1sv6sgrfi6sk7fd8w6-trac-1.4.1.drv
building '/nix/store/6vgrp15i34sc6p1sv6sgrfi6sk7fd8w6-trac-1.4.1.drv' on 'ssh://hexa@phoibe.cysec.de'...
copying path '/nix/store/s48f7k4r0qvxk4crb7yr7l8qw9v1gnyq-python-remove-tests-dir-hook' from 'https://cache.nixos.org'...
copying path '/nix/store/s36k44wp5q70qlr8j83wisf37flrj3ip-hook' from 'https://cache.nixos.org'...
copying path '/nix/store/wdzz0vqcy5i28j6vq0002ni1gmpd3xxw-python-catch-conflicts-hook' from 'https://cache.nixos.org'...
copying path '/nix/store/9gydp66b6wmqgwszavwcayndxdxwm4w5-python-imports-check-hook.sh' from 'https://cache.nixos.org'...
copying path '/nix/store/r5aam18w16zws3p09qnxyd5sd6f60fwl-python-namespaces-hook.sh' from 'https://cache.nixos.org'...
copying path '/nix/store/1lmv4cislj46z2b3am3b8qijzsrgjknb-python3.8-pip-21.0.1' from 'https://cache.nixos.org'...
copying path '/nix/store/76bhd24lkdqrgzrbicbcl70886cbq98y-setuptools-check-hook' from 'https://cache.nixos.org'...
copying path '/nix/store/5kn701rkl9im7yq4wfyrm0way8zl7w10-setuptools-setup-hook' from 'https://cache.nixos.org'...
copying path '/nix/store/1xrf5r3q64xas7xldhbwq2rdynngdnjb-pip-install-hook' from 'https://cache.nixos.org'...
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
Sourcing setuptools-check-hook
Using setuptoolsCheckPhase
unpacking sources
unpacking source archive /nix/store/8wwpc6gzg8z8h9gdmjdhzyk05d3alvw8-Trac-1.4.1.tar.gz
source root is Trac-1.4.1
setting SOURCE_DATE_EPOCH to timestamp 1581483661 of file Trac-1.4.1/setup.cfg
patching sources
configuring
no configure script, doing nothing
building
Executing setuptoolsBuildPhase
Trac doesn't support Python 3 (yet)
builder for '/nix/store/6vgrp15i34sc6p1sv6sgrfi6sk7fd8w6-trac-1.4.1.drv' failed with exit code 1
```
