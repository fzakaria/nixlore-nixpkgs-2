From: "joepie91" <joepie91@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Incorrect superuser setup instructions for paperless service
Date: Fri, 04 Nov 2022 21:04:17 +0000
Message-ID: <199568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/199568
X-GitHub-Login: joepie91
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Problem

The documentation for [services.paperless.passwordFile](https://search.nixos.org/options?channel=22.05&show=services.paperless.passwordFile&from=0&size=50&sort=relevance&type=packages&query=paperless) says the following:

> A file containing the superuser password. A superuser is required to access the web interface. If unset, you can create a superuser manually by running `${dataDir}/paperless-manage createsuperuser`.

... however, actually trying to do so results in the following error:
```
/home/sven〉/var/lib/paperless/paperless-manage createsuperuser                                                                                                                                                                                                       11/04/2022 09:59:36 PM
SystemCheckError: System check identified some issues:

ERRORS:
?: PAPERLESS_CONSUMPTION_DIR is not writeable
        HINT: Set the permissions of 
drwxr-xr-x /var/lib/paperless/consume
 to be writeable by the user running the Paperless services
?: PAPERLESS_DATA_DIR is not writeable
        HINT: Set the permissions of 
drwxr-xr-x /var/lib/paperless
 to be writeable by the user running the Paperless services
?: PAPERLESS_MEDIA_ROOT is not writeable
        HINT: Set the permissions of 
drwxr-xr-x /var/lib/paperless/media
 to be writeable by the user running the Paperless services
```
## Checklist

- [x] checked [latest Nixpkgs manual] \([source][nixpkgs-source]) and [latest NixOS manual] \([source][nixos-source])
- [x] checked [open documentation issues] for possible duplicates
- [x] checked [open documentation pull requests] for possible solutions

[latest Nixpkgs manual]: https://nixos.org/manual/nixpkgs/unstable/
[latest NixOS manual]: https://nixos.org/manual/nixos/unstable/
[nixpkgs-source]: https://github.com/NixOS/nixpkgs/tree/master/doc
[nixos-source]: https://github.com/NixOS/nixpkgs/tree/master/nixos/doc/manual
[open documentation issues]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+label%3A%229.needs%3A+documentation%22
[open documentation pull requests]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+is%3Apr+label%3A%228.has%3A+documentation%22%2C%226.topic%3A+documentation%22

## Proposal

Either the documentation should be updated to remove this instruction, or (preferably) the package should be fixed such that the imperative setup instructions actually work.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/199568
