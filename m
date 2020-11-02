From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: docker-compose leaks python in PATH
Date: Mon, 02 Nov 2020 10:56:36 +0000
Message-ID: <102468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/102468
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
docker-compose leaks the python binary so when I create a shell with docker-compose and a poetry environment, I get in PATH the python from docker-compose and not from my python environment.

**To Reproduce**
```
let
  # replace this with a poetry env/python.withPackages of your own
  myPythonEnv = import ./nix/pyEnv.nix { inherit nixpkgs; };

  nixpkgs = import <nixpkgs> {};

  # last nixpkgs with docker 1.25.0
  # (to avoid the bug https://github.com/docker/compose/issues/7127)
 # I checked against master and the package hasn't changed
  old = import (fetchTarball {
    url = "https://github.com/nixos/nixpkgs/archive/3223730c3d202f34f3833e37caeab875c85621a6.tar.gz";
    sha256 = "05z9lfm3sz8c4ffah5xhc1gcv52b7dhkzmby4lmla7dpq4zsj3gm";
  }) {};

in
nixpkgs.mkShell {
  name = "platform";
  buildInputs = with nixpkgs; [
    old.docker-compose
    myPythonEnv
  ];

}
```
then type python in the shell, you will notice that you get python from docker-compose. if you swap the two buildInputs, then you get myPythonEnv's python in PATH first. That's how I fixed it for now.
@Frostman

**Expected behavior**
I would prefer docker-compose to not propagate python in PATH.. Is that necessary ?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/102468
