From: "Louis Roebben" <covert8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ceph: Fix kmod/modprobe path
Date: Thu, 15 Dec 2022 15:04:05 +0000
Message-ID: <206259.patch.58bfdf892ee9@nixpkgs.nixlore.dev>
In-Reply-To: <206259@nixpkgs.nixlore.dev>
References: <206259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206259/commits/58bfdf892ee99f36c13082a77417b47c517399dc
X-GitHub-Login: covert8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add modprobe to buildInputs so mounting a cephfs volume does not fail on
loading ceph module
---
 pkgs/tools/filesystems/ceph/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/tools/filesystems/ceph/default.nix b/pkgs/tools/filesystems/ceph/default.nix
index be7d0dfb3407..304b004bdfc6 100644
--- a/pkgs/tools/filesystems/ceph/default.nix
+++ b/pkgs/tools/filesystems/ceph/default.nix
@@ -22,6 +22,7 @@
 , graphviz
 , fmt
 , python39
+, kmod
 
 # Optional Dependencies
 , yasm ? null, fcgi ? null, expat ? null
@@ -168,7 +169,7 @@ in rec {
       boost ceph-python-env libxml2 optYasm optLibatomic_ops optLibs3
       malloc zlib openldap lttng-ust babeltrace gperf gtest cunit
       snappy lz4 oath-toolkit leveldb libnl libcap_ng rdkafka
-      cryptsetup sqlite lua icu bzip2
+      cryptsetup sqlite lua icu bzip2 kmod
     ] ++ lib.optionals stdenv.isLinux [
       linuxHeaders util-linux libuuid udev keyutils liburing optLibaio optLibxfs optZfs
       # ceph 14
