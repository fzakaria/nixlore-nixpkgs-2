From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: makeWrapper produces wrapper script with bad interpreter?
Date: Thu, 28 Oct 2021 07:56:45 +0000
Message-ID: <143323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/143323
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

I have a bash script that I package like so:

```nix
    phases = ["unpackPhase" "patchPhase" "installPhase"];

    buildInputs = [ pkgs.git pkgs.makeWrapper ];

    patchPhase = ''
      patchShebangs mirrorit
    '';

    installPhase = ''
      mkdir $out/bin -p
      cp mirrorit $out/bin/mirrorit.wrapped
      makeWrapper $out/bin/mirrorit.wrapped $out/bin/mirrorit --prefix PATH : ${lib.makeBinPath [ pkgs.git ]}
    '';
```

And it worked, but stopped working recently. I am executing that script from a systemd service that is triggered via a timer and I get:

```
/nix/store/9ywr69qi622lrmx5nn88gk8jpmihy0dz-bash-4.4-p23/bin/bash: bad interpreter: No such file or directory
```

### Steps To Reproduce

Not sure.

### Expected behavior

Proper bash executable is referenced.

### Metadata

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.125, NixOS, 21.05.git.5ebb1dca9bb (Okapi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.16`
 - channels(m): `"unstable-20.09pre216896.0729b8c55e0"`
 - nixpkgs: `/var/src/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/143323
