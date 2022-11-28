From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] media-types: init at 10.1.0
Date: Mon, 28 Nov 2022 10:12:13 +0000
Message-ID: <203433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203433
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes
Add package media-types version 10.1.0.
This package includes the latest changes in mime.types.
In nginx mime-types added missing types specified in the recommended nginx settings - https://github.com/h5bp/server-configs-nginx
Also removed duplicate extensions in nginx mime-types.
Example:
```
nginx[130522]: nginx: [warn] duplicate extension "frm", content type: "application/x-maker", previous content type: "application/vnd.ufdl" in /etc/nginx/nginx-mime.types:760
nginx[130522]: nginx: [warn] duplicate extension "fm", content type: "application/x-maker", previous content type: "application/vnd.framemaker" in /etc/nginx/nginx-mime.types:760
nginx[130522]: nginx: [warn] duplicate extension "shp", content type: "application/x-qgis", previous content type: "application/vnd.shp" in /etc/nginx/nginx-mime.types:772
nginx[130522]: nginx: [warn] duplicate extension "shx", content type: "application/x-qgis", previous content type: "application/vnd.shx" in /etc/nginx/nginx-mime.types:772
nginx[130522]: nginx: [warn] duplicate extension "sce", content type: "application/x-scilab", previous content type: "application/vnd.etsi.asic-e+zip" in /etc/nginx/nginx-mime.types:778
nginx[130522]: nginx: [warn] duplicate extension "amr", content type: "audio/AMR", previous content type: "audio/AMR" in /etc/nginx/nginx-mime.types:825
nginx[130522]: nginx: [warn] duplicate extension "awb", content type: "audio/AMR-WB", previous content type: "audio/AMR-WB" in /etc/nginx/nginx-mime.types:826
nginx[130522]: nginx: [warn] duplicate extension "qcp", content type: "audio/EVRC-QCP", previous content type: "audio/EVRC-QCP" in /etc/nginx/nginx-mime.types:836
nginx[130522]: nginx: [warn] duplicate extension "chm", content type: "chemical/x-chemdraw", previous content type: "application/vnd.ms-htmlhelp" in /etc/nginx/nginx-mime.types:884
nginx[130522]: nginx: [warn] duplicate extension "cif", content type: "chemical/x-cif", previous content type: "application/vnd.multiad.creator.cif" in /etc/nginx/nginx-mime.types:885
nginx[130522]: nginx: [warn] duplicate extension "cml", content type: "chemical/x-cml", previous content type: "application/cellml+xml" in /etc/nginx/nginx-mime.types:887
nginx[130522]: nginx: [warn] duplicate extension "sdf", content type: "chemical/x-mdl-sdfile", previous content type: "application/vnd.Kinar" in /etc/nginx/nginx-mime.types:911
nginx[130522]: nginx: [warn] duplicate extension "mpc", content type: "chemical/x-mopac-input", previous content type: "application/vnd.mophun.certificate" in /etc/nginx/nginx-mime.types:917
nginx[130522]: nginx: [warn] duplicate extension "aso", content type: "chemical/x-ncbi-asn1-binary", previous content type: "application/vnd.accpac.simply.aso" in /etc/nginx/nginx-mime.types:922
nginx[130522]: nginx: [warn] duplicate extension "asn", content type: "chemical/x-ncbi-asn1-spec", previous content type: "chemical/x-ncbi-asn1" in /etc/nginx/nginx-mime.types:923
nginx[130522]: nginx: [warn] duplicate extension "pdb", content type: "chemical/x-pdb", previous content type: "application/vnd.palm" in /etc/nginx/nginx-mime.types:924
nginx[130522]: nginx: [warn] duplicate extension "pgb", content type: "image/vnd.globalgraphics.pgb", previous content type: "image/vnd.globalgraphics.pgb" in /etc/nginx/nginx-mime.types:987
nginx[130522]: nginx: [warn] duplicate extension "cpt", content type: "image/x-corelphotopaint", previous content type: "application/mac-compactpro" in /etc/nginx/nginx-mime.types:1008
nginx[130522]: nginx: [warn] duplicate extension "art", content type: "message/rfc822", previous content type: "image/x-jg" in /etc/nginx/nginx-mime.types:1027
nginx[130522]: nginx: [warn] duplicate extension "gsm", content type: "model/vnd.gdl", previous content type: "audio/x-gsm" in /etc/nginx/nginx-mime.types:1043
nginx[130522]: nginx: [warn] duplicate extension "csh", content type: "text/x-csh", previous content type: "application/x-csh" in /etc/nginx/nginx-mime.types:1122
nginx[130522]: nginx: [warn] duplicate extension "sh", content type: "text/x-sh", previous content type: "application/x-sh" in /etc/nginx/nginx-mime.types:1138
nginx[130522]: nginx: [warn] duplicate extension "tcl", content type: "text/x-tcl", previous content type: "application/x-tcl" in /etc/nginx/nginx-mime.types:1139
nginx[130522]: nginx: the configuration file /etc/nginx/nginx.conf syntax is ok
nginx[130522]: nginx: configuration file /etc/nginx/nginx.conf test is successful

```
cc @SuperSandro2000 @pennae @ajs124 @dasJ

###### Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- [x] For non-Linux: Is `sandbox = true` set in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
- [ ] Tested, as applicable:
  - [NixOS test(s)](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
  - and/or [package tests](https://nixos.org/manual/nixpkgs/unstable/#sec-package-tests)
  - or, for functions and "core" functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)
  - made sure NixOS tests are [linked](https://nixos.org/manual/nixpkgs/unstable/#ssec-nixos-tests-linking) to the relevant packages
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [x] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [22.11 Release Notes (or backporting 22.05 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2211-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
  - [ ] (Release notes changes) Ran `nixos/doc/manual/md-to-db.sh` to update generated release notes
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/203433
base-commit: 85458fd2416b4168d04a85f89fd19eb931eee210
