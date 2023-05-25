From: "nikstur" <nikstur@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] systemdMinimal: explicitly disable ukify
Date: Thu, 25 May 2023 20:22:36 +0000
Message-ID: <234063.patch.b174877c3761@nixpkgs.nixlore.dev>
In-Reply-To: <234063@nixpkgs.nixlore.dev>
References: <234063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234063/commits/b174877c3761835c9b9ea94115a7f91eac1a04f5
X-GitHub-Login: nikstur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Without this change you cannot override systemd to include ukify because
ukify depends on `withEfi` but `withEfi` is explicitly disabled in
`systemdMinimal`. However to build ukify, you need `withEfi`.
---
 pkgs/top-level/all-packages.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 1dd37af855d5..b061ffad820f 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -27685,6 +27685,7 @@ with pkgs;
     withTimesyncd = false;
     withTpm2Tss = false;
     withUserDb = false;
+    withUkify = false;
   };
   systemdStage1 = systemdMinimal.override {
     pname = "systemd-stage-1";
