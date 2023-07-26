From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Move wagtail out of the python package set
Date: Wed, 26 Jul 2023 16:04:51 +0000
Message-ID: <245552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/245552
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
Wagtail is an application, not a library, and should therefore not live in the python package set.

Noticed due to breakage when moving the default django version from 3 to 4 in #245436.
```
wagtail> ERROR: Could not find a version that satisfies the requirement Django<4.2,>=3.2 (from wagtail) (from versions: none)
wagtail> ERROR: No matching distribution found for Django<4.2,>=3.2
```
## Remediation

Move the wagtail package into `pkgs/servers/web-apps/`. For its extensions use `packageOverrides` to `callPackage` those derivations.

Example applications doing this are home-assistant or apache-airflow.

## Reasoning

The package set moves at a pace that applications cannot be updated at. Workarounds, like overriding specific packages, are only possibly outside the common python package set, inside the package specific overriden package set.

@sephii

---
GitHub: https://github.com/NixOS/nixpkgs/issues/245552
