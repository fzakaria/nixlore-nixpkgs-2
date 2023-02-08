From: "Ariel Nunez" <54999+ingenieroariel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] Init blink
Date: Wed, 08 Feb 2023 23:57:10 +0000
Message-ID: <215404.patch.f4725de439c2@nixpkgs.nixlore.dev>
In-Reply-To: <215404@nixpkgs.nixlore.dev>
References: <215404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215404/commits/f4725de439c2abe69f8ae0ea415b3faf2553f6a6
X-GitHub-Login: ingenieroariel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/blink/default.nix | 60 ++++++++++++++++++++++++
 pkgs/top-level/aliases.nix               |  1 -
 pkgs/top-level/all-packages.nix          |  2 +
 3 files changed, 62 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/development/tools/blink/default.nix

diff --git a/pkgs/development/tools/blink/default.nix b/pkgs/development/tools/blink/default.nix
new file mode 100644
index 000000000000..e071a2bfc9d5
--- /dev/null
+++ b/pkgs/development/tools/blink/default.nix
@@ -0,0 +1,60 @@
+{ lib, stdenv, fetchFromGitHub
+}:
+
+
+stdenv.mkDerivation (rec {
+  pname = "blink";
+  version = "7d3fa0d1525dd0863dd57cfc4a6e60000795fab6";
+
+  src = fetchFromGitHub {
+    owner = "jart";
+    repo = "blink";
+    rev = "${version}";
+    hash = "sha256-LbvMh3FyV8dHIIQhYAY8U1na79ksmrf5vFmWdfk5cC8=";
+  };
+
+  doCheck = false;
+  enableParallelBuilding = true;
+
+  preCheck = ''
+    rm third_party/cosmo/cosmo.mk
+    # Removing that file because of the following problems:
+    #  > make: *** [third_party/cosmo/cosmo.mk:6: third_party/cosmo/2/intrin_test.com.dbg.gz] Error 127
+    #  > make: *** [third_party/cosmo/cosmo.mk:6: third_party/cosmo/2/lockscale_test.com.gz] Error 127
+    #  > make: *** [third_party/cosmo/cosmo.mk:6: third_party/cosmo/2/lockscale_test.com.dbg.gz] Error 127
+    #  > make: *** [third_party/cosmo/cosmo.mk:6: third_party/cosmo/2/palignr_test.com.gz] Error 127
+  '';
+
+  installPhase = ''
+    runHook preInstall
+    mkdir -p $out/bin
+    install o/blink/blink $out/bin/blink
+    install o/blink/blinkenlights $out/bin/blinkenlights
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "tiniest x86-64-linux emulator";
+
+    longDescription = ''
+    blink is a virtual machine that runs x86-64-linux programs on different operating systems and hardware architectures. It's designed to do the same thing as the qemu-x86_64 command, except that
+
+    blink is 190kb in size, whereas the qemu-x86_64 executable is 4mb
+
+    blink will run your Linux binaries on any POSIX platform, whereas qemu-x86_64 only supports Linux
+
+    blink goes 2x faster than qemu-x86_64 on some benchmarks, such as SSE integer / floating point math. Blink is also faster at running ephemeral programs such as compilers
+    '';
+
+    license = lib.licenses.isc;
+
+    homepage = "https://github.com/jart/blink";
+
+    maintainers = [ ];
+  };
+} // lib.optionalAttrs (stdenv.hostPlatform != stdenv.buildPlatform) {
+  # This may be moved above during a stdenv rebuild.
+  preConfigure = ''
+    configureFlagsArray+=("CC=$CC")
+  '';
+})
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 9598310264d5..70e6957ccde1 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -166,7 +166,6 @@ mapAliases ({
   bitwarden_rs-vault = vaultwarden-vault;
 
 
-  blink = throw "blink has been removed from nixpkgs, it was unmaintained and required python2 at the time of removal"; # Added 2022-01-12
   bs1770gain = throw "bs1770gain has been removed from nixpkgs, as it had no maintainer or reverse dependencies"; # Added 2021-01-02
   bsod = throw "bsod has been removed: deleted by upstream"; # Added 2022-01-07
   btc1 = throw "btc1 has been removed, it was abandoned by upstream"; # Added 2020-11-03
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index ecfdef4b5675..1ac55e7b9cad 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -3823,6 +3823,8 @@ with pkgs;
 
   bless = callPackage ../applications/editors/bless { };
 
+  blink = callPackage ../development/tools/blink { };
+
   blink1-tool = callPackage ../tools/misc/blink1-tool { };
 
   blis = callPackage ../development/libraries/science/math/blis { };
