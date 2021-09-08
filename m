From: "Samuel Ainsworth" <skainsworth@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/20] python3Packages.flatbuffers: don't forget to use self
Date: Wed, 08 Sep 2021 05:35:15 +0000
Message-ID: <137069.patch.94f32d89c214@nixpkgs.nixlore.dev>
In-Reply-To: <137069@nixpkgs.nixlore.dev>
References: <137069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137069/commits/94f32d89c2140c3b5431f3bbdefe6edaa94554a9
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/python-packages.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 07dd487fa555..9f1d53b6a440 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -2701,7 +2701,7 @@ in {
   flatbuffers_2 = callPackage ../development/python-modules/flatbuffers {
     inherit (pkgs) flatbuffers;
   };
-  flatbuffers = flatbuffers_2;
+  flatbuffers = self.flatbuffers_2;
 
   flexmock = callPackage ../development/python-modules/flexmock { };
 
