From: "Adam Simpson" <adam@adamsimpson.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] terminus-cli: init at 3.0.6
Date: Fri, 25 Feb 2022 16:58:35 +0000
Message-ID: <161857.patch.db80d766bf19@nixpkgs.nixlore.dev>
In-Reply-To: <161857@nixpkgs.nixlore.dev>
References: <161857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161857/commits/db80d766bf19aceeb95c50d77bdbfefea753af16
X-GitHub-Login: asimpson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix               |  6 ++++
 .../php-packages/terminus-cli/default.nix     | 33 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 ++
 3 files changed, 41 insertions(+)
 create mode 100644 pkgs/development/php-packages/terminus-cli/default.nix

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 7dea8e39cc5e..51110754c68c 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -14066,4 +14066,10 @@
     github = "nigelgbanks";
     githubId = 487373;
   };
+  asimpson = {
+    name = "Adam Simpson";
+    email = "adam@adamsimpson.net";
+    github = "asimpson";
+    githubId = 1048831;
+  };
 }
diff --git a/pkgs/development/php-packages/terminus-cli/default.nix b/pkgs/development/php-packages/terminus-cli/default.nix
new file mode 100644
index 000000000000..fa5628fd4233
--- /dev/null
+++ b/pkgs/development/php-packages/terminus-cli/default.nix
@@ -0,0 +1,33 @@
+{ stdenv, fetchurl, makeWrapper, unzip, lib, php }:
+
+stdenv.mkDerivation rec {
+  name = "terminus-cli";
+  version = "3.0.6";
+
+  src = fetchurl {
+    url = "https://github.com/pantheon-systems/terminus/releases/download/${version}/terminus.phar";
+    sha256 = "11abwsdfp66dqx3lqk6jw82xq3cvsrjpz336m90kmnq487fqrhhx";
+  };
+
+  dontUnpack = true;
+
+  nativeBuildInputs = [ makeWrapper ];
+
+  installPhase = ''
+    runHook preInstall
+    mkdir -p $out/bin
+    install -D $src $out/libexec/terminus.phar
+    makeWrapper ${php}/bin/php $out/bin/terminus \
+      --add-flags "$out/libexec/terminus.phar" \
+      --prefix PATH : ${lib.makeBinPath [ unzip ]}
+    runHook postInstall
+  '';
+
+  meta = with lib; {
+    description = "A standalone utility for performing operations on the Pantheon Platform";
+    homepage = "https://pantheon.io/docs/terminus";
+    changelog = "https://github.com/pantheon-systems/terminus/blob/3.x/CHANGELOG.md";
+    license = with licenses; [ mit ];
+    maintainers = with maintainers; [ asimpson ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index bd797b5377e4..338504dd996f 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -34757,4 +34757,6 @@ with pkgs;
   honeytail = callPackage ../servers/tracing/honeycomb/honeytail { };
 
   honeyvent = callPackage ../servers/tracing/honeycomb/honeyvent { };
+
+  terminus-cli = callPackage ../development/php-packages/terminus-cli { };
 }
