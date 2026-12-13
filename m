From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] weechat: migrate wrapper to by-name
Date: Sun, 13 Dec 2026 15:19:22 +0000
Message-ID: <601894.patch.21cf2aae3af3@nixpkgs.nixlore.dev>
In-Reply-To: <601894@nixpkgs.nixlore.dev>
References: <601894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601894/commits/21cf2aae3af367ed1b56e87965c5fdd784904753
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/we/weechat/package.nix | 6 ++++++
 pkgs/top-level/all-packages.nix     | 2 --
 2 files changed, 6 insertions(+), 2 deletions(-)
 create mode 100644 pkgs/by-name/we/weechat/package.nix

diff --git a/pkgs/by-name/we/weechat/package.nix b/pkgs/by-name/we/weechat/package.nix
new file mode 100644
index 000000000000..92ecf693940d
--- /dev/null
+++ b/pkgs/by-name/we/weechat/package.nix
@@ -0,0 +1,6 @@
+{
+  wrapWeechat,
+  weechat-unwrapped,
+}:
+
+wrapWeechat weechat-unwrapped { }
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index fb4b7313dd98..3684fc45bfe5 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -8632,8 +8632,6 @@ with pkgs;
     guile = guile_3_0;
   };
 
-  weechat = wrapWeechat weechat-unwrapped { };
-
   weechatScripts = recurseIntoAttrs (callPackage ../applications/networking/irc/weechat/scripts { });
 
   westonLite = weston.override {
