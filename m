From: "ilkecan" <ilkecan@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] rubocop: set meta.mainProgram
Date: Mon, 08 Aug 2022 01:30:48 +0000
Message-ID: <185618.patch.476e66f9c7f5@nixpkgs.nixlore.dev>
In-Reply-To: <185618@nixpkgs.nixlore.dev>
References: <185618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185618/commits/476e66f9c7f540b81f7d25d8850a81cefbf740a6
X-GitHub-Login: ilkecan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ruby-modules/gem-config/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/ruby-modules/gem-config/default.nix b/pkgs/development/ruby-modules/gem-config/default.nix
index 5a6d885159a5..3d95dbfea95e 100644
--- a/pkgs/development/ruby-modules/gem-config/default.nix
+++ b/pkgs/development/ruby-modules/gem-config/default.nix
@@ -564,6 +564,10 @@ in
     buildInputs = [ linux-pam ];
   };
 
+  rubocop = attrs: {
+    meta.mainProgram = "rubocop";
+  };
+
   ruby-libvirt = attrs: {
     buildInputs = [ libvirt pkg-config ];
     buildFlags = [
