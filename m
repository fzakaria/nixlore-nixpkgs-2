From: "Aaron Janse" <aaron@ajanse.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pkgs/top-level: add x86_64-redox
Date: Sun, 26 Jul 2020 11:53:16 +0000
Message-ID: <93905.patch.e1f7d9461b30@nixpkgs.nixlore.dev>
In-Reply-To: <93905@nixpkgs.nixlore.dev>
References: <93905@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93905/commits/e1f7d9461b30d1a777d70a8cf8b983667e27a84d
X-GitHub-Login: aaronjanse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/release-cross.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/top-level/release-cross.nix b/pkgs/top-level/release-cross.nix
index 5e392ff1b88e..af4dab5d263c 100644
--- a/pkgs/top-level/release-cross.nix
+++ b/pkgs/top-level/release-cross.nix
@@ -161,6 +161,10 @@ in
   i686-embedded = mapTestOnCross lib.systems.examples.i686-embedded embedded;
   x86_64-embedded = mapTestOnCross lib.systems.examples.x86_64-embedded embedded;
 
+  # we test `embedded` instead of `linuxCommon` because very few packages
+  # successfully cross-compile to Redox so far
+  x86_64-redox = mapTestOnCross lib.systems.examples.x86_64-unknown-redox embedded;
+
   /* Cross-built bootstrap tools for every supported platform */
   bootstrapTools = let
     tools = import ../stdenv/linux/make-bootstrap-tools-cross.nix { system = "x86_64-linux"; };
