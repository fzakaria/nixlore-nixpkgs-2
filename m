From: "Matthias Beyer" <mail@beyermatthias.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dodo: init at 2022-08-13
Date: Sat, 13 Aug 2022 09:31:32 +0000
Message-ID: <186415.patch.3bd93002e2ec@nixpkgs.nixlore.dev>
In-Reply-To: <186415@nixpkgs.nixlore.dev>
References: <186415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186415/commits/3bd93002e2ecf0a72ce1503d1cbbe86a4dd1a421
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Matthias Beyer <mail@beyermatthias.de>
---
 .../networking/mailreaders/dodo/default.nix   | 42 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  3 ++
 2 files changed, 45 insertions(+)
 create mode 100644 pkgs/applications/networking/mailreaders/dodo/default.nix

diff --git a/pkgs/applications/networking/mailreaders/dodo/default.nix b/pkgs/applications/networking/mailreaders/dodo/default.nix
new file mode 100644
index 000000000000..99abd6ded16e
--- /dev/null
+++ b/pkgs/applications/networking/mailreaders/dodo/default.nix
@@ -0,0 +1,42 @@
+{ pkgs
+, lib
+, python3
+, makeWrapper
+, notmuch
+, w3m
+}:
+
+python3.pkgs.buildPythonApplication rec {
+  pname = "dodo";
+  version = "unstable-2022-06-09";
+  format = "pyproject";
+
+  src = pkgs.fetchFromGitHub {
+    repo = pname;
+    owner = "akissinger";
+    rev = "b377e05ab507c7bec427e3bac0c35b68bd67d9fc";
+    sha256 = "sha256-GcOcCB93/q84zPdiY8CgZN9MQtG2BG0miGsasonmofs=";
+  };
+
+  nativeBuildInputs = with python3.pkgs; [ setuptools-scm makeWrapper ];
+
+  propagatedBuildInputs = with python3.pkgs; [
+    bleach
+    pyqt5
+    pyqt5_sip
+    pyqtwebengine
+  ];
+
+  postInstall = ''
+    wrapProgram $out/bin/dodo --prefix PATH ":" \
+      ${lib.makeBinPath [ notmuch w3m ]}
+  '';
+
+  meta = with lib; {
+    description = "A graphical, hackable email client based on notmuch";
+    homepage = "https://github.com/akissinger/dodo";
+    license = licenses.gpl3Only;
+    maintainers = with maintainers; [ matthiasbeyer ];
+  };
+}
+
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index eecc50b96c10..09f3cfba3278 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -22988,6 +22988,9 @@ with pkgs;
   dovecot = callPackage ../servers/mail/dovecot {
     openssl = openssl_1_1;
   };
+
+  dodo = callPackage ../applications/networking/mailreaders/dodo {};
+
   dovecot_pigeonhole = callPackage ../servers/mail/dovecot/plugins/pigeonhole { };
   dovecot_fts_xapian = callPackage ../servers/mail/dovecot/plugins/fts_xapian { };
 
