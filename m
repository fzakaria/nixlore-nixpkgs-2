From: "A cursed quail" <quail@cursedquail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dotty: use preFixup instead of fixupPhase
Date: Mon, 21 Nov 2022 04:36:13 +0000
Message-ID: <202139.patch.403a7405ab5b@nixpkgs.nixlore.dev>
In-Reply-To: <202139@nixpkgs.nixlore.dev>
References: <202139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202139/commits/403a7405ab5b337b6f08349be0b7e2d09cadbc13
X-GitHub-Login: cursedquail
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/scala/bare.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/compilers/scala/bare.nix b/pkgs/development/compilers/scala/bare.nix
index 92d22ca7d6e6..1914156e59d6 100644
--- a/pkgs/development/compilers/scala/bare.nix
+++ b/pkgs/development/compilers/scala/bare.nix
@@ -17,7 +17,9 @@ stdenv.mkDerivation rec {
     mv * $out
   '';
 
-  fixupPhase = ''
+  # Use preFixup instead of fixupPhase
+  # because we want the default fixupPhase as well
+  preFixup = ''
         bin_files=$(find $out/bin -type f ! -name common)
         for f in $bin_files ; do
           wrapProgram $f --set JAVA_HOME ${jre} --prefix PATH : '${ncurses.dev}/bin'
