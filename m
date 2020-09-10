From: "Nick Hu" <me@nickhu.co.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pam-gnupg: init at 0.1
Date: Thu, 10 Sep 2020 16:54:39 +0000
Message-ID: <97680.patch.86a23471631d@nixpkgs.nixlore.dev>
In-Reply-To: <97680@nixpkgs.nixlore.dev>
References: <97680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97680/commits/86a23471631d1203267d59bcc1c8485fe8af9a9c
X-GitHub-Login: NickHu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/pam_gnupg/default.nix | 28 ++++++++++++++++++++
 pkgs/top-level/all-packages.nix              |  2 ++
 2 files changed, 30 insertions(+)
 create mode 100644 pkgs/os-specific/linux/pam_gnupg/default.nix

diff --git a/pkgs/os-specific/linux/pam_gnupg/default.nix b/pkgs/os-specific/linux/pam_gnupg/default.nix
new file mode 100644
index 000000000000..ded41481f934
--- /dev/null
+++ b/pkgs/os-specific/linux/pam_gnupg/default.nix
@@ -0,0 +1,28 @@
+{ stdenv, fetchFromGitHub, autoreconfHook, pam, gnupg }:
+
+stdenv.mkDerivation rec {
+  pname = "pam-gnupg";
+  version = "0.1";
+
+  nativeBuildInputs = [ autoreconfHook ];
+  buildInputs = [ pam gnupg ];
+  installFlags = [ "DESTDIR=$(out)" ];
+
+  src = fetchFromGitHub {
+    owner = "cruegge";
+    repo = pname;
+    rev = "v${version}";
+    sha256 = "0b70mazyvcbg6xyqllm62rwhbz0y94pcy202db1qyy4w8466bhsw";
+  };
+  meta = with stdenv.lib; {
+    description = "Unlocks GnuPG keys on login";
+    longDescription = ''
+      A PAM module that hands over your login password to gpg-agent. This can be useful if you are using a GnuPG-based password manager like pass.
+    '';
+    homepage = "https://github.com/cruegge/pam-gnupg";
+
+    license = licenses.gpl3;
+    maintainers = [ maintainers.nickhu ];
+    platforms = platforms.linux;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index fff6dd98b460..59d87f6a1f9b 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -18225,6 +18225,8 @@ in
 
   pam_ccreds = callPackage ../os-specific/linux/pam_ccreds { };
 
+  pam_gnupg = callPackage ../os-specific/linux/pam_gnupg { };
+
   pam_krb5 = callPackage ../os-specific/linux/pam_krb5 { };
 
   pam_ldap = callPackage ../os-specific/linux/pam_ldap { };
