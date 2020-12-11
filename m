From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: gnutar: reproducible by default?
Date: Fri, 11 Dec 2020 09:26:40 +0000
Message-ID: <106643@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/106643
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There are a number of places where we pass options to gnutar to make the output reproducible:

* NixOS system tarball
* bazel packages
* docker tools
* kernel headers
* bootstrap tools
* python setuptools sdist

Perhaps we should consider adding a setuphook to gnutar to make this the default behavior:

    TAR_OPTIONS="--mtime="@$SOURCE_DATE_EPOCH" --sort=name ${TAR_OPTIONS:-}"

(as discussed in https://github.com/NixOS/nixpkgs/pull/105680)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/106643
