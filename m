From: "bcdarwin" <bcdarwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `quarto` can't build mixed Python and R documents due to `rPackages.reticulate` not finding the Python interpreter
Date: Thu, 20 Jul 2023 21:02:13 +0000
Message-ID: <244575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/244575
X-GitHub-Login: bcdarwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
See title.

### Steps To Reproduce

`git add` the following `flake.nix` to a fresh git repo and run `nix build`.
```
{
  description = "Demonstration of `reticulate` being broken unable to find Python interpreter in Quarto";

  outputs = { self, nixpkgs }:
    let pkgs = nixpkgs.legacyPackages.x86_64-linux; in rec {
      packages.x86_64-linux.default = pkgs.stdenv.mkDerivation rec {
        pname = "mixed-python-and-R-quarto-documents-broken";
        version = "0.0.1";

        working = pkgs.writeText "working.qmd"
          ''
          ```{python}
          import numpy as np
          ```
          '';

        alsoWorking = pkgs.writeText "also-working.qmd"
          ''
          ```{r}
          2 + 2
          ```
          '';

        broken = pkgs.writeText "broken.qmd"
          ''
          ```{python}
          import numpy as np
          ```
          ```{r}
          2 + 2
          ```
          '';

        src = pkgs.hello;

        buildInputs = with pkgs; [
          (quarto.override {
             extraRPackages = with pkgs.rPackages; [ reticulate ];
             extraPythonPackages = ps: with ps; [ numpy ];
           })
        ];
        preBuild = ''export HOME=$(mktemp -d)'';
        buildPhase = ''
          runHook preBuild
          quarto render ${working} --to html -o working.html
          quarto render ${alsoWorking} --to html -o also-working.html
          quarto render ${broken} --to html -o broken.html
          runHook postBuild
        '';

        installPhase = ''
          runHook preInstall
          mkdir $out
          cp *html $out
          runHook postInstall
        '';
      };
    };
}
```
### Expected behavior
A clear and concise description of what you expected to happen.

### Screenshots
If applicable, add screenshots to help explain your problem.

### Additional context
Add any other context about the problem here.

### Notify maintainers

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
output here
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/244575
