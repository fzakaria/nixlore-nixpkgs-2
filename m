From: "Robert Scott" <code@humanleg.org.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] minio: add patches for CVE-2023-28432 & CVE-2023-28434
Date: Sat, 15 Apr 2023 21:27:02 +0000
Message-ID: <226354.patch.3bd87b187464@nixpkgs.nixlore.dev>
In-Reply-To: <226354@nixpkgs.nixlore.dev>
References: <226354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226354/commits/3bd87b1874641faf163dbedb8d8b1a461871112b
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/minio/default.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/pkgs/servers/minio/default.nix b/pkgs/servers/minio/default.nix
index 0455f9e86aca..dd77ca20f948 100644
--- a/pkgs/servers/minio/default.nix
+++ b/pkgs/servers/minio/default.nix
@@ -30,6 +30,16 @@ buildGoModule rec {
       url = "https://github.com/minio/minio/commit/a7188bc9d0f0a5ae05aaf1b8126bcd3cb3fdc485.patch";
       sha256 = "sha256-9y7cua6r2hp+cK+rn2b4FMbHbmVXudFTt8ZffUEpkMQ=";
     })
+    (fetchpatch {
+      name = "CVE-2023-28432.patch";
+      url = "https://github.com/minio/minio/commit/3b5dbf90468b874e99253d241d16d175c2454077.patch";
+      sha256 = "sha256-tYMMyv8fi1Nu8uSVZV2GT8m74FX2DN+7Ljg6GQK2VXY=";
+    })
+    (fetchpatch {
+      name = "CVE-2023-28434.patch";
+      url = "https://github.com/minio/minio/commit/67f4ba154a27a1b06e48bfabda38355a010dfca5.patch";
+      sha256 = "sha256-7XQ4jIUldhIqhN4fV8qhf6NVKh+oC0Rxc98T7GlonmE=";
+    })
   ];
 
   vendorSha256 = "sha256-wB3UiuptT6D0CIUlHC1d5k0rjIxNeh5yAWOmYpyLGmA=";
