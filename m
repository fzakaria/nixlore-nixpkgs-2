From: "Arnout Engelen" <arnout@bzzt.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] jabba: easy access to various JDK versions
Date: Fri, 04 Dec 2020 22:39:01 +0000
Message-ID: <105924.patch.632dbfbeceef@nixpkgs.nixlore.dev>
In-Reply-To: <105924@nixpkgs.nixlore.dev>
References: <105924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105924/commits/632dbfbeceef0bf7cb6ec069dba672ef0c772998
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As a developer it can sometimes be helpful to test/run code on a variety of different JDK variants and versions. Typically distributions ship only a few
variants/versions, and you'd rely on a tool like jabba or sdkman to install specific different ones. Now those tools are not very 'nix-like'.

This PR introduces a more 'nix-like' way of downloading and installing the binary JDK distributions offered by 'jabba'.

You can install one, for example, with `nix-shell -p "jabba.adopt.\"1.13.0-2\""`.
---
 .../compilers/jabba/adopt-openj9.nix          |  541 +++++
 pkgs/development/compilers/jabba/adopt.nix    |  587 +++++
 pkgs/development/compilers/jabba/default.nix  |   14 +
 .../compilers/jabba/graalvm-ce-java11.nix     |  219 ++
 .../compilers/jabba/graalvm-ce-java8.nix      |  748 ++++++
 pkgs/development/compilers/jabba/graalvm.nix  |  748 ++++++
 pkgs/development/compilers/jabba/hashes.json  |  204 ++
 pkgs/development/compilers/jabba/index.json   | 1402 +++++++++++
 pkgs/development/compilers/jabba/jdk.nix      |   58 +
 .../compilers/jabba/openjdk-ri.nix            |  380 +++
 pkgs/development/compilers/jabba/openjdk.nix  |  472 ++++
 pkgs/development/compilers/jabba/update.py    |   82 +
 pkgs/development/compilers/jabba/zulu.nix     | 2151 +++++++++++++++++
 pkgs/top-level/all-packages.nix               |    2 +
 14 files changed, 7608 insertions(+)
 create mode 100644 pkgs/development/compilers/jabba/adopt-openj9.nix
 create mode 100644 pkgs/development/compilers/jabba/adopt.nix
 create mode 100644 pkgs/development/compilers/jabba/default.nix
 create mode 100644 pkgs/development/compilers/jabba/graalvm-ce-java11.nix
 create mode 100644 pkgs/development/compilers/jabba/graalvm-ce-java8.nix
 create mode 100644 pkgs/development/compilers/jabba/graalvm.nix
 create mode 100644 pkgs/development/compilers/jabba/hashes.json
 create mode 100644 pkgs/development/compilers/jabba/index.json
 create mode 100644 pkgs/development/compilers/jabba/jdk.nix
 create mode 100644 pkgs/development/compilers/jabba/openjdk-ri.nix
 create mode 100644 pkgs/development/compilers/jabba/openjdk.nix
 create mode 100755 pkgs/development/compilers/jabba/update.py
 create mode 100644 pkgs/development/compilers/jabba/zulu.nix

[nixlore: this patch is 453090 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/development/compilers/jabba/adopt-openj9.nix b/pkgs/development/compilers/jabba/adopt-openj9.nix
diff --git a/pkgs/development/compilers/jabba/adopt.nix b/pkgs/development/compilers/jabba/adopt.nix
diff --git a/pkgs/development/compilers/jabba/default.nix b/pkgs/development/compilers/jabba/default.nix
diff --git a/pkgs/development/compilers/jabba/graalvm-ce-java11.nix b/pkgs/development/compilers/jabba/graalvm-ce-java11.nix
diff --git a/pkgs/development/compilers/jabba/graalvm-ce-java8.nix b/pkgs/development/compilers/jabba/graalvm-ce-java8.nix
diff --git a/pkgs/development/compilers/jabba/graalvm.nix b/pkgs/development/compilers/jabba/graalvm.nix
diff --git a/pkgs/development/compilers/jabba/hashes.json b/pkgs/development/compilers/jabba/hashes.json
diff --git a/pkgs/development/compilers/jabba/index.json b/pkgs/development/compilers/jabba/index.json
diff --git a/pkgs/development/compilers/jabba/jdk.nix b/pkgs/development/compilers/jabba/jdk.nix
diff --git a/pkgs/development/compilers/jabba/openjdk-ri.nix b/pkgs/development/compilers/jabba/openjdk-ri.nix
diff --git a/pkgs/development/compilers/jabba/openjdk.nix b/pkgs/development/compilers/jabba/openjdk.nix
diff --git a/pkgs/development/compilers/jabba/update.py b/pkgs/development/compilers/jabba/update.py
diff --git a/pkgs/development/compilers/jabba/zulu.nix b/pkgs/development/compilers/jabba/zulu.nix
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/632dbfbeceef0bf7cb6ec069dba672ef0c772998.patch
