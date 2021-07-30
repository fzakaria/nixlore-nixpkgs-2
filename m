From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: cargoLock.lockFile is broken
Date: Fri, 30 Jul 2021 10:31:42 +0000
Message-ID: <132056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/132056
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
cargoLock.lockFile currently does not work and fails in cargoSetupPostPatchHook.

### Steps To Reproduce
Steps to reproduce the behavior:
1. try to build the following nix expression from https://github.com/NixOS/nixpkgs/pull/131538
2. the lock file is available here https://github.com/vrmiguel/ouch/blob/master/Cargo.lock
```nix
{ lib, rustPlatform, fetchFromGitHub }:

rustPlatform.buildRustPackage rec {
  pname = "ouch";
  version = "0.1.5";

  src = fetchFromGitHub {
    owner = "vrmiguel";
    repo = pname;
    rev = version;
    sha256 = "00ah8hgrppa61jhwb74zl5b509q0yp2pp27w9frm814iqx70qn38";
  };

  cargoLock = {
    lockFile = ./Cargo.lock;
  };

  cargoSha256 = "181aq8r78g4bl1ndlwl54ws5ccrwph0mmk9506djxvfdy3hndxkg";

  meta = with lib; {
    description = "Taking the pain away from file (de)compression";
    homepage = "https://github.com/vrmiguel/ouch";
    license = licenses.mit;
    maintainers = [ maintainers.psibi ];
  };
}
```

```ShellSession
$ nix-build -A ouch
this derivation will be built:
  /nix/store/f39071gy3qrnv0raja0armcmz1i0nkr7-ouch-0.1.5.drv
building '/nix/store/f39071gy3qrnv0raja0armcmz1i0nkr7-ouch-0.1.5.drv' on 'ssh-ng://bill.r'...
copying 0 paths...
building '/nix/store/f39071gy3qrnv0raja0armcmz1i0nkr7-ouch-0.1.5.drv'...
unpacking sources
'unpacking source archive /nix/store/jgf24040yc62rvrp6v5n1kggakd7qbqd-source
source root is source
patching sources
Executing cargoSetupPostPatchHook
Validating consistency between /build/source//Cargo.lock and /build//Cargo.lock
/nix/store/mbahsiqqj61wjyh2yyzflxpf35hdpjbz-diffutils-3.7/bin/diff: /build/source//Cargo.lock: No such file or directory
/nix/store/mbahsiqqj61wjyh2yyzflxpf35hdpjbz-diffutils-3.7/bin/diff: /build//Cargo.lock: No such file or directory
ERROR: Missing Cargo.lock from src. Expected to find it at: /build/source//Cargo.lock 
Hint: You can use the cargoPatches attribute to add a Cargo.lock manually to the build
```

### Expected behavior
The Cargo.lock file should be applied

### Additional context
Add any other context about the problem here.

### Notify maintainers
@danieldk 

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
output here
```

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/132056
