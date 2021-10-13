From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] cmake/setup-hook.sh: don't change timestamp of unmodified files
Date: Wed, 13 Oct 2021 07:50:44 +0000
Message-ID: <141465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141465
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Noticed the problem in non-deterministic plasma5Packages.kirigami2 package:

    $ nix build -f . plasma5Packages.kirigami2 --rebuild
    $ diffoscope ... ....check
    --- ...-kirigami2-5.85.0/share/kdevappwizard/templates/kirigami.tar.bz2
    +++ ...-kirigami2-5.85.0.check/share/kdevappwizard/templates/kirigami.tar.bz2
    ─ kirigami.tar
    ├── file list
    │ @@ -1,16 +1,16 @@
    │ -drwxr-xr-x   0        0        0        0 2021-10-10 00:56:49.334166 ./
    │ --rw-r--r--   0        0        0      974 2021-10-10 00:56:49.333166 ./CMakeLists.txt
    │ +drwxr-xr-x   0        0        0        0 2021-10-13 07:37:14.344414 ./
    │ +-rw-r--r--   0        0        0      974 2021-10-13 07:37:14.343414 ./CMakeLists.txt

It happens because cmake/setup-hook.sh always updates timestamp for
this template CMakeLists.txt file. Instead of working it around in
leaf package let's avoid changing any attributes on original
CMakeLists.txt if it was not modified by a sed statement.

While at it log file names that are actually changed by sed statement.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/141465
base-commit: ae1e984513f65c034c877ce007ae134df73aa5c4
