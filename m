From: "rski" <rski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.jenkinsapi: fix build
Date: Sun, 28 Jun 2020 11:50:00 +0000
Message-ID: <91673.rc446640636@nixpkgs.nixlore.dev>
In-Reply-To: <91673.rc446605650@nixpkgs.nixlore.dev>
References: <91673@nixpkgs.nixlore.dev> <91673.rc446605650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91673#discussion_r446640636
X-GitHub-Login: rski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/jenkinsapi/default.nix b/pkgs/development/python-modules/jenkinsapi/default.nix
> @@ -19,14 +24,19 @@ buildPythonPackage rec {
>    };
>  
>    propagatedBuildInputs = [ pytz requests ];
> -  buildInputs = [ coverage mock nose unittest2 ];
> +  checkInputs = [ mock nose unittest2 pycodestyle pylint pytest pytest-mock requests-kerberos toml ];

mmmaybe. I can't actually build it for python2, and it seems like I might have stumbled onto a deeper issue:
```
nix-env --show-trace -f default.nix -iA python2Packages.jenkinsapi
installing 'python2.7-jenkinsapi-0.3.11'
error: while evaluating the attribute 'drvPath' at /home/rski/Code/nixpkgs/lib/customisation.nix:163:7:
while evaluating the attribute 'nativeBuildInputs' of the derivation 'python2.7-jenkinsapi-0.3.11' at /home/rski/Code/nixpkgs/pkgs/development/interpreters/python/mk-python-derivation.nix:108:3:
while evaluating the attribute 'out.outPath' at /home/rski/Code/nixpkgs/lib/customisation.nix:156:13:
while evaluating the attribute 'nativeBuildInputs' of the derivation 'python2.7-pylint-1.9.5' at /home/rski/Code/nixpkgs/pkgs/development/interpreters/python/mk-python-derivation.nix:108:3:
while evaluating 'getOutput' at /home/rski/Code/nixpkgs/lib/attrsets.nix:464:23, called from undefined position:
while evaluating 'callPackageWith' at /home/rski/Code/nixpkgs/lib/customisation.nix:117:35, called from /home/rski/Code/nixpkgs/pkgs/top-level/python-packages.nix:5318:15:
while evaluating 'makeOverridable' at /home/rski/Code/nixpkgs/lib/customisation.nix:67:24, called from /home/rski/Code/nixpkgs/lib/customisation.nix:121:8:
while evaluating anonymous function at /home/rski/Code/nixpkgs/pkgs/development/python-modules/pyenchant/default.nix:1:1, called from /home/rski/Code/nixpkgs/lib/customisation.nix:69:16:
while evaluating 'makeOverridablePythonPackage' at /home/rski/Code/nixpkgs/pkgs/top-level/python-packages.nix:31:37, called from /home/rski/Code/nixpkgs/pkgs/development/python-modules/pyenchant/default.nix:8:1:
while evaluating 'makeOverridable' at /home/rski/Code/nixpkgs/lib/customisation.nix:67:24, called from /home/rski/Code/nixpkgs/pkgs/top-level/python-packages.nix:33:12:
while evaluating anonymous function at /home/rski/Code/nixpkgs/pkgs/development/interpreters/python/mk-python-derivation.nix:31:1, called from /home/rski/Code/nixpkgs/lib/customisation.nix:69:16:
pyenchant-3.1.1 not supported for interpreter python2.7
```
```
nix-env --show-trace -f default.nix -iA python27Packages.pylint
installing 'python2.7-pylint-1.9.5'
error: while evaluating the attribute 'drvPath' at /home/rski/Code/nixpkgs/lib/customisation.nix:163:7:
while evaluating the attribute 'nativeBuildInputs' of the derivation 'python2.7-pylint-1.9.5' at /home/rski/Code/nixpkgs/pkgs/development/interpreters/python/mk-python-derivation.nix:108:3:
while evaluating 'getOutput' at /home/rski/Code/nixpkgs/lib/attrsets.nix:464:23, called from undefined position:
while evaluating 'callPackageWith' at /home/rski/Code/nixpkgs/lib/customisation.nix:117:35, called from /home/rski/Code/nixpkgs/pkgs/top-level/python-packages.nix:5318:15:
while evaluating 'makeOverridable' at /home/rski/Code/nixpkgs/lib/customisation.nix:67:24, called from /home/rski/Code/nixpkgs/lib/customisation.nix:121:8:
while evaluating anonymous function at /home/rski/Code/nixpkgs/pkgs/development/python-modules/pyenchant/default.nix:1:1, called from /home/rski/Code/nixpkgs/lib/customisation.nix:69:16:
while evaluating 'makeOverridablePythonPackage' at /home/rski/Code/nixpkgs/pkgs/top-level/python-packages.nix:31:37, called from /home/rski/Code/nixpkgs/pkgs/development/python-modules/pyenchant/default.nix:8:1:
while evaluating 'makeOverridable' at /home/rski/Code/nixpkgs/lib/customisation.nix:67:24, called from /home/rski/Code/nixpkgs/pkgs/top-level/python-packages.nix:33:12:
while evaluating anonymous function at /home/rski/Code/nixpkgs/pkgs/development/interpreters/python/mk-python-derivation.nix:31:1, called from /home/rski/Code/nixpkgs/lib/customisation.nix:69:16:
pyenchant-3.1.1 not supported for interpreter python2.7
```
so it's not something i have done.
pyenchant has:
```
  disabled = isPy27;
```
and the !python2 pylint doesn't depend on it at all, https://github.com/NixOS/nixpkgs/commit/eb0d5fc3f076ad8fbac43158e77277066bbe28b9. I think I need to open a pr to also remove it from the 1.9 inputs.
