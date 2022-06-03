From: "Daniel Thwaites" <danthwaites30@btinternet.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nfs4-acl-tools: init at 0.3.7
Date: Fri, 03 Jun 2022 16:19:09 +0000
Message-ID: <176132.patch.9e3867877917@nixpkgs.nixlore.dev>
In-Reply-To: <176132@nixpkgs.nixlore.dev>
References: <176132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176132/commits/9e38678779174504189a44ab0069a0831a45219d
X-GitHub-Login: danth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../filesystems/nfs4-acl-tools/default.nix    | 30 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 ++
 2 files changed, 32 insertions(+)
 create mode 100644 pkgs/tools/filesystems/nfs4-acl-tools/default.nix

diff --git a/pkgs/tools/filesystems/nfs4-acl-tools/default.nix b/pkgs/tools/filesystems/nfs4-acl-tools/default.nix
new file mode 100644
index 000000000000..95adc6bd392e
--- /dev/null
+++ b/pkgs/tools/filesystems/nfs4-acl-tools/default.nix
@@ -0,0 +1,30 @@
+{ lib, fetchgit, stdenv, autoreconfHook269, gnumake, libtool, attr }:
+
+stdenv.mkDerivation rec {
+  pname = "nfs4-acl-tools";
+  version = "0.3.7";
+
+  src = fetchgit {
+    url = "git://git.linux-nfs.org/projects/bfields/nfs4-acl-tools.git";
+    rev = "${pname}-${version}";
+    sha256 = "McDRqKSFMy2iDUJReqRNr+4uSEd6o5D0e9r3qVXrCVM=";
+  };
+
+  nativeBuildInputs = [ autoreconfHook269 ];
+  MAKE = "${gnumake}/bin/make";
+  LIBTOOL = "${libtool}/bin/libtool";
+
+  buildInputs = [ attr.dev ];
+
+  meta = with lib; {
+    description = "Linux NFSv4 ACL tools (provides nfs4_getfacl, nfs4_setfacl and nfs4_editfacl)";
+
+    # University of Michigan license
+    # http://git.linux-nfs.org/?p=bfields/nfs4-acl-tools.git;a=blob_plain;f=COPYING;hb=HEAD
+    # I couldn't find a canonical URL to add it the Nixpkgs list of licenses
+
+    homepage = "http://git.linux-nfs.org/?p=bfields/nfs4-acl-tools.git;a=summary";
+    maintainers =  with maintainers; [ danth ];
+    platforms = platforms.unix;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 708572206a04..486db6e4f985 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -8637,6 +8637,8 @@ with pkgs;
 
   nfs-ganesha = callPackage ../servers/nfs-ganesha { };
 
+  nfs4-acl-tools = callPackage ../tools/filesystems/nfs4-acl-tools { };
+
   ngrep = callPackage ../tools/networking/ngrep { };
 
   neuron-notes = haskell.lib.compose.justStaticExecutables (haskell.lib.compose.generateOptparseApplicativeCompletion "neuron" haskellPackages.neuron);
