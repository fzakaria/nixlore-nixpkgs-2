From: "flexagoon" <flexagoon@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] Apply suggestions from code review
Date: Thu, 28 Oct 2021 15:03:36 +0000
Message-ID: <143400.patch.9c6ab90a6a8e@nixpkgs.nixlore.dev>
In-Reply-To: <143400@nixpkgs.nixlore.dev>
References: <143400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143400/commits/9c6ab90a6a8e2453c45774a0ebd68754b1d56f5e
X-GitHub-Login: flexagoon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/jackett/default.nix | 50 +++++++++++++++-----------------
 1 file changed, 23 insertions(+), 27 deletions(-)

diff --git a/pkgs/servers/jackett/default.nix b/pkgs/servers/jackett/default.nix
index 058f7fe17ec6..dbe314303bc0 100644
--- a/pkgs/servers/jackett/default.nix
+++ b/pkgs/servers/jackett/default.nix
@@ -33,43 +33,39 @@ stdenv.mkDerivation rec {
   pname = "jackett";
   version = "0.19.84";
 
-  src =
-    if stdenv.isAarch32 then
-      fetchurl
-        {
-          url = "https://github.com/Jackett/Jackett/releases/download/v${version}/Jackett.Binaries.LinuxARM32.tar.gz";
-          sha256 = "1iqv8k437rlik83mq019aq157p8bhk8sp2k28lp7mga66vs6wkhb";
-        }
-    else if stdenv.isAarch64 then
-      fetchurl
-        {
-          url = "https://github.com/Jackett/Jackett/releases/download/v${version}/Jackett.Binaries.LinuxARM64.tar.gz";
-          sha256 = "1sxp8s09m4gx1xv0cdyxdz5fqg5ihbzrnq9qy54wp34p5v3jknjh";
-        }
-    else if stdenv.isDarwin then
-      fetchurl
-        {
-          url = "https://github.com/Jackett/Jackett/releases/download/v${version}/Jackett.Binaries.macOS.tar.gz";
-          sha256 = "1489pgp1y77crpnnm5mfwvz81400hm3cnv0fq753wfpmgm9g4d4q";
-        }
-    else
-      fetchurl {
-        url = "https://github.com/Jackett/Jackett/releases/download/v${version}/Jackett.Binaries.LinuxAMDx64.tar.gz";
-        sha256 = "0dfxnkql7l6dpyqiwd9al8a0nr93s5avb7k7pj0mlq8q38lb8bfk";
-      };
+  src = rec {
+    x86_64-linux = fetchurl {
+      url = "https://github.com/Jackett/Jackett/releases/download/v${version}/Jackett.Binaries.LinuxAMDx64.tar.gz";
+      sha256 = "0dfxnkql7l6dpyqiwd9al8a0nr93s5avb7k7pj0mlq8q38lb8bfk";
+    };
+    armv7a-linux = fetchurl {
+      url = "https://github.com/Jackett/Jackett/releases/download/v${version}/Jackett.Binaries.LinuxARM32.tar.gz";
+      sha256 = "1iqv8k437rlik83mq019aq157p8bhk8sp2k28lp7mga66vs6wkhb";
+    };
+    armv7l-linux = armv7a-linux;
+    aarch64-linux = fetchurl {
+      url = "https://github.com/Jackett/Jackett/releases/download/v${version}/Jackett.Binaries.LinuxARM64.tar.gz";
+      sha256 = "1sxp8s09m4gx1xv0cdyxdz5fqg5ihbzrnq9qy54wp34p5v3jknjh";
+    };
+    x86_64-darwin = fetchurl {
+      url = "https://github.com/Jackett/Jackett/releases/download/v${version}/Jackett.Binaries.macOS.tar.gz";
+      sha256 = "1489pgp1y77crpnnm5mfwvz81400hm3cnv0fq753wfpmgm9g4d4q";
+    };
+  }.${stdenv.hostPlatform.system} or (throw "Unsupported system: ${stdenv.hostPlatform.system}");
 
   nativeBuildInputs = [ autoPatchelfHook makeWrapper ];
 
   buildInputs = [ stdenv.cc.cc.lib krb5 lttng-ust-2-10 zlib ];
 
-  libssl = openssl.out;
-
   installPhase = ''
     mkdir -p $out/{bin,share/jackett}
     cp -r * $out/share/jackett
     makeWrapper $out/share/jackett/jackett $out/bin/jackett \
       --set DOTNET_SYSTEM_GLOBALIZATION_INVARIANT 1 \
-      --set LD_LIBRARY_PATH LD_LIBRARY_PATH:$libssl/lib
+      --set LD_LIBRARY_PATH LD_LIBRARY_PATH:${openssl.out}/lib
+
+    # Legacy
+    ln -s $out/bin/jackett $out/bin/Jackett
   '';
 
   meta = with lib; {
