From: "Winter" <winter@winter.cafe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] jesec-libtorrent: patch test to pass with glibc 2.34
Date: Wed, 13 Apr 2022 03:55:43 +0000
Message-ID: <168441.patch.3f0ba39c1d8c@nixpkgs.nixlore.dev>
In-Reply-To: <168441@nixpkgs.nixlore.dev>
References: <168441@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168441/commits/3f0ba39c1d8c59aacf43da8ca35bb097afd4136f
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../p2p/jesec-rtorrent/libtorrent-glibc-2.34.patch  | 13 +++++++++++++
 .../networking/p2p/jesec-rtorrent/libtorrent.nix    |  4 ++++
 2 files changed, 17 insertions(+)
 create mode 100644 pkgs/tools/networking/p2p/jesec-rtorrent/libtorrent-glibc-2.34.patch

diff --git a/pkgs/tools/networking/p2p/jesec-rtorrent/libtorrent-glibc-2.34.patch b/pkgs/tools/networking/p2p/jesec-rtorrent/libtorrent-glibc-2.34.patch
new file mode 100644
index 000000000000..ee00c30656ba
--- /dev/null
+++ b/pkgs/tools/networking/p2p/jesec-rtorrent/libtorrent-glibc-2.34.patch
@@ -0,0 +1,13 @@
+diff --git a/test/net/test_address_info.cc b/test/net/test_address_info.cc
+index ef104c96..59e0f56f 100644
+--- a/test/net/test_address_info.cc
++++ b/test/net/test_address_info.cc
+@@ -58,7 +58,7 @@ TEST_F(test_address_info, test_basic) {
+                                               nullptr,
+                                               nullptr,
+                                               std::placeholders::_1),
+-                                    EAI_NONAME));
++                                    EAI_AGAIN));
+   ASSERT_TRUE(test_valid_ai_ref_err(std::bind(torrent::ai_get_addrinfo,
+                                               "2001:db8:a::22123",
+                                               nullptr,
diff --git a/pkgs/tools/networking/p2p/jesec-rtorrent/libtorrent.nix b/pkgs/tools/networking/p2p/jesec-rtorrent/libtorrent.nix
index d46e4a159399..0f4d983947a8 100644
--- a/pkgs/tools/networking/p2p/jesec-rtorrent/libtorrent.nix
+++ b/pkgs/tools/networking/p2p/jesec-rtorrent/libtorrent.nix
@@ -18,9 +18,12 @@ stdenv.mkDerivation rec {
     hash = "sha256-S3DOKzXkvU+ZJxfrxwLXCVBnepzmiZ+3iiQqz084BEk=";
   };
 
+  patches = [ ./libtorrent-glibc-2.34.patch ];
+
   nativeBuildInputs = [
     cmake
   ];
+
   buildInputs = [
     openssl
     zlib
@@ -30,6 +33,7 @@ stdenv.mkDerivation rec {
   preCheck = ''
     export LD_LIBRARY_PATH=$LD_LIBRARY_PATH''${LD_LIBRARY_PATH:+:}$PWD
   '';
+
   checkInputs = [
     gtest
   ];
