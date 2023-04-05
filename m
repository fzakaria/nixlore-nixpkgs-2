From: "tabe" <tabe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: texi2html emits an error "Undefined subroutine &Locale::Messages::dgettext called at ..."
Date: Wed, 05 Apr 2023 03:23:52 +0000
Message-ID: <224761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/224761
X-GitHub-Login: tabe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Calling `nixos-22.11`'s `texi2html` exits with an error.
For example, running `texi2html --version` fails.
It seems the same for `nixos-unstable`'s.
A workaround is to add `gettext` to the package's `buildInputs`.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Save the followings as `flake.nix` and `flake.lock`, respectively:
````
{
  description = "An issue of texi2html";

  inputs.nixpkgs.url = github:NixOS/nixpkgs/nixos-22.11;
  # inputs.nixpkgs.url = github:NixOS/nixpkgs/nixos-unstable;

  outputs = { self, nixpkgs }: let
    allSystems = [ "x86_64-linux" "aarch64-linux" "x86_64-darwin" "aarch64-darwin" ];

    forAllSystems = f: nixpkgs.lib.genAttrs allSystems (system: f {
      pkgs = import nixpkgs { inherit system; };
    });

    deriv = name: pkgs: texi2html:
      pkgs.runCommand name {
        buildInputs = [ texi2html ];
      } "texi2html --version > $out";

    ko = pkgs:
      deriv "ko" pkgs pkgs.texi2html;

    ok = pkgs:
      let
        texi2html = pkgs.texi2html.overrideAttrs (self: super: {
          buildInputs = super.buildInputs ++ [ pkgs.gettext ];
        });
      in deriv "ok" pkgs texi2html;

  in {
    packages = forAllSystems ({ pkgs }: {
      default = ko pkgs;
      ok = ok pkgs;
    });
  };
}
````
and
````
{
  "nodes": {
    "nixpkgs": {
      "locked": {
        "lastModified": 1680498889,
        "narHash": "sha256-4nGFBm+oILOO6DPoKTPxVlfkZSxCOY4W25zSRHESK48=",
        "owner": "NixOS",
        "repo": "nixpkgs",
        "rev": "799d153e4f316143a9db0eb869ecf44d8d4c0356",
        "type": "github"
      },
      "original": {
        "owner": "NixOS",
        "ref": "nixos-22.11",
        "repo": "nixpkgs",
        "type": "github"
      }
    },
    "root": {
      "inputs": {
        "nixpkgs": "nixpkgs"
      }
    }
  },
  "root": "root",
  "version": 7
}
````
2. Run:
   ``nix --extra-experimental-features "nix-command flakes" build``
3. Then an error happens like the followings:
    ````
    error: builder for '/nix/store/nqwd9yj3x0k264n4jqgpqzmydgd9s8si-ko.drv' failed with exit code 2;
       last 1 log lines:
       > Undefined subroutine &Locale::Messages::dgettext called at /nix/store/hkmi02gn7n70qd1hc05dcj295pcp59mv-texi2html-5.0/bin/texi2html line 29628.
       For full logs, run 'nix log /nix/store/nqwd9yj3x0k264n4jqgpqzmydgd9s8si-ko.drv'.
    ````
5. Note that ``nix --extra-experimental-features "nix-command flakes" build .#ok`` succeeds.

### Expected behavior
No error happens.

### Screenshots
N/A

### Additional context
Adding the dependency on `perlPackages.libintl-perl` and/or `perlPackages.LocaleGettext` instead of  `gettext` did not prevent the issue.

### Notify maintainers
@MarcWeber

### Metadata
```console
% nix-shell -p nix-info --run "nix-info -m"
 - system: `"aarch64-darwin"`
 - host os: `Darwin 22.3.0, macOS 13.2.1`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.14.1`
 - channels(abe): `"home-manager"`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/224761
