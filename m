From: "TuxCoder" <git@o-g.at>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] byobu: add `gettext` to nativeBuildInputs also remove not needed buildInputs, add strictdeps
Date: Mon, 12 Jun 2023 18:20:53 +0000
Message-ID: <237406.patch.fa8117a0a6dd@nixpkgs.nixlore.dev>
In-Reply-To: <237406@nixpkgs.nixlore.dev>
References: <237406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237406/commits/fa8117a0a6dddd487817b40dc8c4bcd12fea2b69
X-GitHub-Login: TuxCoder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/byobu/default.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/misc/byobu/default.nix b/pkgs/tools/misc/byobu/default.nix
index 23df93172e99..51654320e0cd 100644
--- a/pkgs/tools/misc/byobu/default.nix
+++ b/pkgs/tools/misc/byobu/default.nix
@@ -16,8 +16,9 @@ stdenv.mkDerivation rec {
 
   doCheck = true;
 
-  nativeBuildInputs = [ makeWrapper ];
-  buildInputs = [ perl gettext ];
+  strictdeps = true;
+  nativeBuildInputs = [ makeWrapper gettext ];
+  buildInputs = [ perl ]; # perl is needed for `lib/byobu/include/*` scripts
   propagatedBuildInputs = [ textual-window-manager screen ];
 
   postPatch = ''
