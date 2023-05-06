From: "renatoGarcia" <renatoGarcia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Internal Snakemake import failure when outside of `nix develop`
Date: Sat, 06 May 2023 18:47:44 +0000
Message-ID: <230376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/230376
X-GitHub-Login: renatoGarcia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With a Snakefile like this:

```Snakemake
rule aa:
    output:
        'foo.txt'
    run:
        shell('echo bar > foo.txt')
```

when running inside of a `nix develop`:

```nix
{
  inputs.nixpkgs.url = "nixpkgs/nixos-22.11";
  outputs = { self, nixpkgs }: {
    devShells.x86_64-linux.default = nixpkgs.legacyPackages.x86_64-linux.mkShell {
      nativeBuildInputs = [
        nixpkgs.legacyPackages.x86_64-linux.snakemake
      ];
    };
  };
}
```

`snakemake -c1 foo.txt` will build the foo.txt file with no problem.

However, if either installing Snakemake systemwide or running it with `nix run
'nixpkgs/nixos-22.11#snakemake' -- -c1 foo.txt`, an error like:
```
nix/store/rpri9nb8xpwwqakyrqbg8zdslkjs2hd3-python3-3.10.11/bin/python3.10: No module named snakemake
```
will be triggered.

This is related to the `run:` rule parameter. Any time a `run:` is present, that error arises.
Running with this Snakefile:
```snakemake
rule aa:
    output:
        'foo.txt'
    shell:
        'echo bar > foo.txt'
```
both running approaches will work with no problem.

Even if changing the [building function](https://github.com/NixOS/nixpkgs/blob/cc45a3f8c98e1c33ca996e3504adefbf660a72d1/pkgs/applications/science/misc/snakemake/default.nix#L6) from `buildPythonApplication` to `buildPythonPackage` this bug will persist.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/230376
