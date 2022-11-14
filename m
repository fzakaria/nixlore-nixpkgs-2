From: "archer-65" <mario.liguori.056@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] notmuch-mailmover: init at 0.1.0
Date: Mon, 14 Nov 2022 16:43:22 +0000
Message-ID: <201203.patch.804fddcf9b0a@nixpkgs.nixlore.dev>
In-Reply-To: <201203@nixpkgs.nixlore.dev>
References: <201203@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201203/commits/804fddcf9b0a8f556a9b38efbc7c8eec1de52444
X-GitHub-Login: archer-65
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../mailreaders/notmuch/notmuch-mailmover.nix | 27 +++++++++++++++++++
 1 file changed, 27 insertions(+)
 create mode 100644 pkgs/applications/networking/mailreaders/notmuch/notmuch-mailmover.nix

diff --git a/pkgs/applications/networking/mailreaders/notmuch/notmuch-mailmover.nix b/pkgs/applications/networking/mailreaders/notmuch/notmuch-mailmover.nix
new file mode 100644
index 000000000000..73bb50a0fe40
--- /dev/null
+++ b/pkgs/applications/networking/mailreaders/notmuch/notmuch-mailmover.nix
@@ -0,0 +1,27 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  rustPlatform,
+}:
+rustPlatform.buildRustPackage rec {
+  pname = "notmuch-mailmover";
+  version = "0.1.0";
+
+  src = fetchFromGitHub {
+    owner = "michaeladler";
+    repo = pname;
+    rev = "v${version}";
+    sha256 = lib.fakeSha256;
+  };
+
+  cargoSha256 = lib.fakeSha256;
+
+  meta = with lib; {
+    description = "Application to assign notmuch tagged mails to IMAP folders";
+    homepage = "https://github.com/michaeladler/notmuch-mailmover/";
+    license = licenses.asl20;
+    maintainers = with maintainers; [archer-65];
+    platforms = platforms.all;
+  };
+}
