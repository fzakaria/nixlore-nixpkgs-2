From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: k2pdfopt is missing tesseract data
Date: Thu, 27 Aug 2020 19:50:53 +0000
Message-ID: <96492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/96492
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
k2pdfopt is missing tesseract data so I imagine OCR of french does not work so well.

```
k2pdfopt v2.51a (w/MuPDF,DjVuLibre,OCR) (c) 1970, GPLv3, http://willus.com
    Compiled Jan  1 1970 with Gnu C v9.2.0 for Linux on x64.

Initializing OCR for 2 threads ..
4.1.1 [SSE+AVX]
    Tesseract data folder = ''
    Tesseract languages: eng [LSTM+Tess]
```

**To Reproduce**
Steps to reproduce the behavior:
```
k2pdfopt -x -gs -ui- -col 1 /tmp/foo.pdf
```

**Expected behavior**
Tesseract has french :)

**Additional context**
the tesseract derivation has options to enable only specific languages, and defaults to all languages.

**Notify maintainers**
@bosu @danielfullmer 

**Metadata**
 - system: `"x86_64-linux"`
 - host os: `Linux 5.7.15, NixOS, 20.03.2778.20904118004 (Markhor)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.6`
 - channels(root): `"nixos-20.03.2778.20904118004, nixos-hardware, nixos-unstable-20.09pre237781.32b46dd897a"`
 - channels(symphorien): `"home-manager-20.03"`
 - channels(foo): `"home-manager-20.03"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute: [ k2pdfopt ]
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/96492
