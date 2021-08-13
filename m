From: "Yureka" <yuka@yuka.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] thunderbird: fix update script
Date: Fri, 13 Aug 2021 10:28:58 +0000
Message-ID: <133744.patch.9f2c848f4f7b@nixpkgs.nixlore.dev>
In-Reply-To: <133744@nixpkgs.nixlore.dev>
References: <133744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133744/commits/9f2c848f4f7b4a5d7d60a387be3a754029027e82
X-GitHub-Login: yu-re-ka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/mailreaders/thunderbird/update.nix          | 7 +++++++
 1 file changed, 7 insertions(+)
 create mode 100644 pkgs/applications/networking/mailreaders/thunderbird/update.nix

diff --git a/pkgs/applications/networking/mailreaders/thunderbird/update.nix b/pkgs/applications/networking/mailreaders/thunderbird/update.nix
new file mode 100644
index 000000000000..d6f1a007faa4
--- /dev/null
+++ b/pkgs/applications/networking/mailreaders/thunderbird/update.nix
@@ -0,0 +1,7 @@
+{ callPackage
+, ...
+}@args:
+
+callPackage ../../browsers/firefox/update.nix ({
+  baseUrl = "http://archive.mozilla.org/pub/thunderbird/releases/";
+} // (builtins.removeAttrs args ["callPackage"]))
