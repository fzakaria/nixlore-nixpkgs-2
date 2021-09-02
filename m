From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_0/2]_syncserver:_1.8.0_=E2=86=92_1.9.1?=
Date: Thu, 02 Sep 2021 01:55:48 +0000
Message-ID: <136435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136435
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is work in progress attempt at fixing Firefox sync server. The latest version claims to support Python 3 but unfortunately, many of its dependencies don’t (e.g. mozsvc [depends](https://github.com/mozilla-services/mozservices/issues/41) on umemcached, which has been abandoned). But we cannot simply use Python 2 because the versions of some dependencies in Nixpkgs no longer support that. That means we need to re-introduce them to `python2Packages`.

Previous effort to remove this package: https://github.com/NixOS/nixpkgs/pull/74725

---
GitHub: https://github.com/NixOS/nixpkgs/pull/136435
base-commit: 070fa4cefc5b7bd0c8f95850adfcb4f0bf4bd09a
