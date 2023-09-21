From: "0n-s" <0n-s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Module to configure LibreOffice declaratively
Date: Thu, 21 Sep 2023 21:37:19 +0000
Message-ID: <256576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/256576
X-GitHub-Login: 0n-s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
LibreOffice is a piece of software with an absolutely ungodly amount of configuration options. One can override the default values of these configuration options, as seen [here](https://wiki.documentfoundation.org/Deployment_and_Migration#Some_tricks_for_post_deployment_configuration) (despite the example, this is not specific to Windows; equivalent path in NixOS is `${pkgs.libreoffice}/lib/libreoffice/share/registry`). There are also a bunch of options in `${pkgs.libreoffice}/lib/libreoffice/program/sofficerc`, which can e.g. be used to disable the splash screen.

It would be nice to have a NixOS module to configure these options, especially since it would reduce the amount of XML one has to write.

One very small obstacle here is that, AFAIK (i.e. I did an strace), LibreOffice only looks in its installation directory for configuration overrides & the `sofficerc` file. At least the latter is probably a bug specific to NixOS, since on Arch Linux one can use `/etc/libreoffice/sofficerc`, & both can be trivially worked around with a patch if necessary.


### Steps to reproduce
N/A


## Technical details
N/A

---
GitHub: https://github.com/NixOS/nixpkgs/issues/256576
