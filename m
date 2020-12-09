From: "Christian Kampka" <christian@kampka.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] m4: Link against compiler-rt when builing with clang
Date: Wed, 09 Dec 2020 21:23:50 +0000
Message-ID: <106487.patch.8c968d99bcbd@nixpkgs.nixlore.dev>
In-Reply-To: <106487@nixpkgs.nixlore.dev>
References: <106487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106487/commits/8c968d99bcbd06572ca1a172b6d5a79ffd710105
X-GitHub-Login: kampka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/misc/gnum4/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/tools/misc/gnum4/default.nix b/pkgs/development/tools/misc/gnum4/default.nix
index 2e3e4acfdc1b..03ded2d791cd 100644
--- a/pkgs/development/tools/misc/gnum4/default.nix
+++ b/pkgs/development/tools/misc/gnum4/default.nix
@@ -15,6 +15,8 @@ stdenv.mkDerivation {
 
   doCheck = false;
 
+  CFLAGS = stdenv.lib.optionals (stdenv.cc.isClang) [ "--rtlib=compiler-rt" ];
+
   configureFlags = [ "--with-syscmd-shell=${stdenv.shell}" ];
 
   # Upstream is aware of it; it may be in the next release.
