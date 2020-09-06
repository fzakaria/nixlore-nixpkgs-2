From: "erikarvstedt" <erikarvstedt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] Fix paperless and other Python pkgs
Date: Sun, 06 Sep 2020 11:18:24 +0000
Message-ID: <97283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97283
X-GitHub-Login: erikarvstedt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This fixes:
- django_extensions. The old version was incompatible with the newly updated version of `factory_boy`,
- django-picklefield: The source was missing test files.
- paperless: The pkg needed older versions of `factory_boy` and `django_extensions`.
  This also fixes the corresponding NixOS test.

This is the complete closure of dependents/referrers of all changed pkgs:

```
django_extensions -----------------\
                                    |---> hyperkitty
django-picklefield --> django-q  --/

paperless --> (none, leaf node)

```
All pkgs in this graph are now building again. This PR is strictly fixing pkgs and introduces no new breakage.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/97283
base-commit: f961ac6695ad04d028576f7baa48fdf28344be6d
