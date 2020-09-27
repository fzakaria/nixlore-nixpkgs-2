From: "Andrew Fontaine" <andrew@afontaine.ca>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] minio: support building on darwin
Date: Sun, 27 Sep 2020 15:32:17 +0000
Message-ID: <98953.patch.c6f53210b804@nixpkgs.nixlore.dev>
In-Reply-To: <98953@nixpkgs.nixlore.dev>
References: <98953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98953/commits/c6f53210b8041949892865b81262de8e1f393c2d
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Modified build command and flags to allow successful build on Darwin
systems. Based on flags in GitHub issue from minio project [0]

[0]: https://github.com/minio/minio/issues/10188#issuecomment-668223207

(cherry picked from commit 5e1cb57bf89d6bb087b5c74207a747d46ede7add)
---
 pkgs/servers/minio/default.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/servers/minio/default.nix b/pkgs/servers/minio/default.nix
index 19e228b1624c..4a14dca660b3 100644
--- a/pkgs/servers/minio/default.nix
+++ b/pkgs/servers/minio/default.nix
@@ -23,6 +23,15 @@ buildGoModule rec {
     sed -i "s/CommitID.*/CommitID = \"${src.rev}\"/g" cmd/build-constants.go
   '';
 
+  postConfigure = ''
+    export CGO_ENABLED=0
+  '';
+
+  buildFlagsArray = [
+    "-tags=kqueue"
+    "-trimpath"
+  ];
+
   passthru.tests.minio = nixosTests.minio;
 
   meta = with stdenv.lib; {
