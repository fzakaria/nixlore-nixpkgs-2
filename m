From: "iko-soy" <iko-soy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] runLaTeX: fixed empty table of contents + refactor
Date: Wed, 18 Nov 2020 16:37:15 +0000
Message-ID: <104185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104185
X-GitHub-Login: iko-soy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

The current behavior of `nixpkgs.texFunctions.runLaTeX` does not always yield a valid document. More precisely, the builder determines whether LaTeX should be run additional times based on the files written during the previous run and whether the logs mention the need for a rerun. However, there are situations when the document needs to be rebuilt but there is no indication of it. An example of such a situation is the presence of a table of contents in the document. If the document is built once, the table of contents will be empty. LaTeX needs to be run twice to get a proper table of contents.

The current versions of nixpkgs yields a document with an empty table of contents:
```bash
cat <<EOF > default.nix
(import (builtins.fetchGit {
  url = "https://github.com/NixOS/nixpkgs";
  rev = "f2e4de720d80775eb198b252f0f31af6cbcce99e";
}) {}).texFunctions.runLaTeX {rootFile = ./doc.tex;}
EOF

cat <<EOF > doc.tex
\documentclass[12pt]{article}
\begin{document}
\tableofcontents
\section{Hello}
\end{document}
EOF

nix-build
```
[doc.pdf](https://github.com/NixOS/nixpkgs/files/5561341/doc.pdf)

![Screenshot 2020-11-18 at 19 28 27](https://user-images.githubusercontent.com/6209627/99557914-3d1c4300-29d4-11eb-9d88-7c4de760c5bb.png)

My branch yields a non-empty table of contents which seems to clearly be more desireable:
```bash
cat <<EOF > default.nix
(import (builtins.fetchGit {
  url = "https://github.com/ilyakooo0/nixpkgs";
  ref = "fix-latex-empty-contents";
}) {}).texFunctions.runLaTeX {rootFile = ./doc.tex;}
EOF

cat <<EOF > doc.tex
\documentclass[12pt]{article}
\begin{document}
\tableofcontents
\section{Hello}
\end{document}
EOF

nix-build
```
[doc.pdf](https://github.com/NixOS/nixpkgs/files/5561349/doc.pdf)
![Screenshot 2020-11-18 at 19 29 47](https://user-images.githubusercontent.com/6209627/99558092-6ccb4b00-29d4-11eb-9769-92f1627f4054.png)

###### Perofmance considerations

The only situation where the additional `runLaTeX` would not have been needed is when there is no table of contents and `runLaTeX` would have been run once (when bibTeX was not used). If building the document called `runLaTeX` multiple times before this PR, then the number `runLaTeX` calls will not be changed.

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [ ] NixOS
   - [x] macOS
   - [ ] other Linux distributions
- [x] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/104185
base-commit: 6625284c397b44bc9518a5a1567c1b5aae455c08
