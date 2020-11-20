From: "Jules Aguillon" <juloo.dsi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] notmuch: Add ruby bindings to the search path
Date: Fri, 20 Nov 2020 19:12:39 +0000
Message-ID: <104407.patch.210212acba39@nixpkgs.nixlore.dev>
In-Reply-To: <104407@nixpkgs.nixlore.dev>
References: <104407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104407/commits/210212acba39a04ac92658aad3513f15a69da9aa
X-GitHub-Login: Julow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

They are required by the vim plugin.
Use a setup-hook to set RUBYLIB. This seems like a hacky way.
---
 .../networking/mailreaders/notmuch/default.nix         | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/pkgs/applications/networking/mailreaders/notmuch/default.nix b/pkgs/applications/networking/mailreaders/notmuch/default.nix
index ed1b2072cdb4..aebbdbae3f5b 100644
--- a/pkgs/applications/networking/mailreaders/notmuch/default.nix
+++ b/pkgs/applications/networking/mailreaders/notmuch/default.nix
@@ -93,6 +93,16 @@ stdenv.mkDerivation rec {
     moveToOutput bin/notmuch-emacs-mua $emacs
   '' + optionalString withVim ''
     make -C vim DESTDIR="$out/share/vim" prefix="" install
+  '' + optionalString (!isNull ruby) ''
+    make -C bindings/ruby install DESTDIR="" prefix="$out" install
+    # This is very specific, see pkgs/development/interpreters/ruby/default.nix
+    mkdir -p $out/nix-support
+    cat > $out/nix-support/setup-hook <<EOF
+    notmuchRubyBindingLibPath() {
+      addToSearchPath RUBYLIB \$1/lib/ruby/vendor_ruby/${ruby.version.libDir}/${stdenv.targetPlatform.system}
+    }
+    addEnvHooks "$hostOffset" notmuchRubyBindingLibPath
+    EOF
   '';
 
   dontGzipMan = true; # already compressed
