From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/libvirtd: improved swtpm support
Date: Mon, 11 Oct 2021 22:50:32 +0000
Message-ID: <141242.c940499881@nixpkgs.nixlore.dev>
In-Reply-To: <141242@nixpkgs.nixlore.dev>
References: <141242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141242#issuecomment-940499881
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

One idea:

```patch
diff --git a/pkgs/tools/security/swtpm/default.nix b/pkgs/tools/security/swtpm/default.nix
index daceff1486e..8afc6011d9b 100644
--- a/pkgs/tools/security/swtpm/default.nix
+++ b/pkgs/tools/security/swtpm/default.nix
@@ -33,6 +33,7 @@ stdenv.mkDerivation rec {
     perl # for pod2man
     autoreconfHook
   ];
+
   buildInputs = [
     libtpms
     openssl libtasn1 libseccomp
@@ -40,10 +41,19 @@ stdenv.mkDerivation rec {
     gnutls
   ];
 
+  preBuild = ''
+    TMPDIR="$(mktemp -d)"
+  '';
+
   configureFlags = [
     "--with-cuse"
+    "--localstatedir=$TMPDIR"
   ];
 
+  postInstall = ''
+    mv "$TMPDIR" "$out"
+  '';
+
   enableParallelBuilding = true;
 
   outputs = [ "out" "man" ];
````

This will set `--localstatedir` to a temporary directory and afterwards move the result to `$out`. It builds, however I did not tested if it actually works.
