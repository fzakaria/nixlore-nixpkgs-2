From: "Jules Aguillon" <juloo.dsi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] notmuch: Fix setup-hook for the ruby bindings
Date: Fri, 20 Nov 2020 19:12:40 +0000
Message-ID: <104407.patch.9fb7910fa0df@nixpkgs.nixlore.dev>
In-Reply-To: <104407@nixpkgs.nixlore.dev>
References: <104407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104407/commits/9fb7910fa0dff0d0a5d490db15ea553a00349db2
X-GitHub-Login: Julow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/mailreaders/notmuch/default.nix             | 7 ++-----
 1 file changed, 2 insertions(+), 5 deletions(-)

diff --git a/pkgs/applications/networking/mailreaders/notmuch/default.nix b/pkgs/applications/networking/mailreaders/notmuch/default.nix
index aebbdbae3f5b..2b3e003f9a6e 100644
--- a/pkgs/applications/networking/mailreaders/notmuch/default.nix
+++ b/pkgs/applications/networking/mailreaders/notmuch/default.nix
@@ -95,13 +95,10 @@ stdenv.mkDerivation rec {
     make -C vim DESTDIR="$out/share/vim" prefix="" install
   '' + optionalString (!isNull ruby) ''
     make -C bindings/ruby install DESTDIR="" prefix="$out" install
-    # This is very specific, see pkgs/development/interpreters/ruby/default.nix
+    # This is very hacky, see pkgs/development/interpreters/ruby/default.nix
     mkdir -p $out/nix-support
     cat > $out/nix-support/setup-hook <<EOF
-    notmuchRubyBindingLibPath() {
-      addToSearchPath RUBYLIB \$1/lib/ruby/vendor_ruby/${ruby.version.libDir}/${stdenv.targetPlatform.system}
-    }
-    addEnvHooks "$hostOffset" notmuchRubyBindingLibPath
+    addToSearchPath RUBYLIB $out/lib/ruby/vendor_ruby/${ruby.version.libDir}/${stdenv.targetPlatform.system}
     EOF
   '';
 
