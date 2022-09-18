From: "cafkafk" <christina@cafkafk.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] lambda-lisp-blc: init at 2022-09-18
Date: Sun, 18 Sep 2022 19:42:04 +0000
Message-ID: <191840.patch.bb21f3549fe1@nixpkgs.nixlore.dev>
In-Reply-To: <191840@nixpkgs.nixlore.dev>
References: <191840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191840/commits/bb21f3549fe1be530024c8adbb9d67ad1932b5ab
X-GitHub-Login: cafkafk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../interpreters/lambda-lisp/default.nix      | 107 ++++++++++++++++++
 pkgs/top-level/all-packages.nix               |   2 +
 2 files changed, 109 insertions(+)
 create mode 100644 pkgs/development/interpreters/lambda-lisp/default.nix

diff --git a/pkgs/development/interpreters/lambda-lisp/default.nix b/pkgs/development/interpreters/lambda-lisp/default.nix
new file mode 100644
index 000000000000..18de974ba6fb
--- /dev/null
+++ b/pkgs/development/interpreters/lambda-lisp/default.nix
@@ -0,0 +1,107 @@
+# Lambda Lisp has several backends, here we are using
+# the blc one. Ideally, this should be made into several
+# pnames such as lambda-lisp-blc, lambda-lisp-lazyk,
+# lambda-lisp-clamb, etc.
+
+{ lib
+, stdenv
+, fetchFromGitHub
+, fetchurl
+, wget
+}:
+
+stdenv.mkDerivation rec {
+  version = "2022-08-18";
+  pname = "lambda-lisp-blc";
+
+  src = fetchFromGitHub {
+    owner = "woodrush";
+    repo = "lambdalisp";
+    rev = "2119cffed1ab2005f08ab3cfca92028270f08725";
+    sha256 = "sha256-ml2xQ8s8sux+6GwTw8mID3PEOcH6hn8tyc/UI5tFaO0=";
+  };
+
+  # Here are the backends needed for later.
+  # - [ ] TODO: figure out if they should be packaged
+  # - [ ] TODO: setup logic for different backends
+  # needed later
+  # uniCSrc = fetchurl {
+  #   url = "https://tromp.github.io/cl/uni.c";
+  #   sha256 = "sha256-JmbqQp2VOkpdPNoSWQmG3uBxdgyIu4r2Ch8bBGyQ4H4=";
+  # };
+
+  # needed later
+  # clambSrc = fetchFromGitHub {
+  #   owner = "irori";
+  #   repo = "clamb";
+  #   rev = "44c1208697f394e22857195be5ea73bfdd48ebd1";
+  #   sha256 = "sha256-1lGg2NBoxAKDCSnnPn19r/hwBC5paAKUnlcsUv3dpNY=";
+  # };
+
+  # needed later
+  # lazykSrc = fetchFromGitHub {
+  #   owner = "irori";
+  #   repo = "lazyk";
+  #   rev = "5edb0b834d0af5f7413c484eb3795d47ec2e3894";
+  #   sha256 = "sha256-1lGg2NBoxAKDCSnnPn19r/hwBC5paAKUnlcsUv3dpNY=";
+  # };
+
+  blcSrc = fetchurl {
+    url = "https://justine.lol/lambda/Blc.S?v=2";
+    sha256 = "sha256-qt7vDtn9WvDoBaLESCyyscA0u74914e8ZKhLiUAN52A=";
+  };
+
+  flatSrc = fetchurl {
+    url = "https://justine.lol/lambda/flat.lds";
+    sha256 = "sha256-HxX+10rV86zPv+UtF+n72obtz3DosWLMIab+uskxIjA=";
+  };
+
+  installPhase = ''
+    runHook preInstall
+    make
+
+    mkdir -p ./build
+    cp $blcSrc ./build/Blc.S
+    cp $flatSrc ./build/flat.lds
+    cd build;
+    cat Blc.S | sed -e 's/#define.*TERMS.*//' > Blc.ext.S;
+    cc -c -DTERMS=50000000 -o Blc.o Blc.ext.S
+    ld.bfd -o Blc Blc.o -T flat.lds
+    cd ..;
+    mv build/Blc ./bin
+    install -D -t $out/bin bin/Blc
+    install -D -t $out/lib bin/lambdalisp.blc
+
+    cd build;
+    cc ../tools/asc2bin.c -O2 -o asc2bin;
+    cd ..;
+    mv build/asc2bin ./bin;
+    chmod 755 ./bin/asc2bin;
+    install -D -t $out/bin bin/asc2bin
+
+    echo -e "#!/bin/sh\n( cat $out/lib/lambdalisp.blc | $out/bin/asc2bin; cat ) | $out/bin/Blc" > lambda-lisp-blc
+    chmod +x lambda-lisp-blc
+
+    install -D -t $out/bin lambda-lisp-blc
+    runHook postInstall
+  '';
+
+  meta = with lib; {
+    description = "A Lisp interpreter written in untyped lambda calculus";
+    homepage = "https://github.com/woodrush/lambdalisp";
+    longDescription = ''
+    	LambdaLisp is a Lisp interpreter written as a closed untyped lambda calculus term.
+	It is written as a lambda calculus term LambdaLisp = λx. ... which takes a string
+	x as an input and returns a string as an output. The input x is the Lisp program
+	and the user's standard input, and the output is the standard output. Characters
+	are encoded into lambda term representations of natural numbers using the Church
+	encoding, and strings are encoded as a list of characters with lists expressed as
+	lambdas in the Mogensen-Scott encoding, so the entire computation process solely
+	consists of the beta-reduction of lambda terms, without introducing any
+	non-lambda-type object.
+    '';
+    license = licenses.mit;
+    maintainers = with maintainers; [ cafkafk ];
+    platforms = platforms.unix;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index e35d9a37baba..a0bf8c72ca1a 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -15186,6 +15186,8 @@ with pkgs;
 
   konf = callPackage ../development/tools/konf { };
 
+  lambda-lisp = callPackage ../development/interpreters/lambda-lisp { };
+
   lolcode = callPackage ../development/interpreters/lolcode { };
 
   love_0_10 = callPackage ../development/interpreters/love/0.10.nix { };
