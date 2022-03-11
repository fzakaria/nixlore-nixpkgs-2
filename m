From: "Dmitriy" <43755002+psydvl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] tdesktop-beta: init at 3.6.0
Date: Fri, 11 Mar 2022 21:22:48 +0000
Message-ID: <163705.patch.7479e7e87741@nixpkgs.nixlore.dev>
In-Reply-To: <163705@nixpkgs.nixlore.dev>
References: <163705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163705/commits/7479e7e8774129ca7b0531b98b45b4f224857c15
X-GitHub-Login: psydvl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../instant-messengers/telegram/tdesktop/beta.nix          | 7 +++++++
 .../instant-messengers/telegram/tdesktop/generic.nix       | 2 +-
 .../instant-messengers/telegram/tdesktop/update.py         | 4 ++++
 pkgs/top-level/all-packages.nix                            | 4 ++++
 4 files changed, 16 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/applications/networking/instant-messengers/telegram/tdesktop/beta.nix

diff --git a/pkgs/applications/networking/instant-messengers/telegram/tdesktop/beta.nix b/pkgs/applications/networking/instant-messengers/telegram/tdesktop/beta.nix
new file mode 100644
index 000000000000..9e3f30285b7a
--- /dev/null
+++ b/pkgs/applications/networking/instant-messengers/telegram/tdesktop/beta.nix
@@ -0,0 +1,7 @@
+{ callPackage, ... } @ args:
+
+callPackage ./generic.nix (args // {
+  pname = "telegram-desktop-beta";
+  version = "3.6.0";
+  sha256 = "0zcjm08nfdlxrsv0fi6dqg3lk52bcvsxnsf6jm5fv6gf5v9ia3hq";
+})
diff --git a/pkgs/applications/networking/instant-messengers/telegram/tdesktop/generic.nix b/pkgs/applications/networking/instant-messengers/telegram/tdesktop/generic.nix
index 8fae5df7c229..7c298ce79d61 100644
--- a/pkgs/applications/networking/instant-messengers/telegram/tdesktop/generic.nix
+++ b/pkgs/applications/networking/instant-messengers/telegram/tdesktop/generic.nix
@@ -193,6 +193,6 @@ env.mkDerivation rec {
     platforms = platforms.linux;
     homepage = "https://desktop.telegram.org/";
     changelog = "https://github.com/telegramdesktop/tdesktop/releases/tag/v${version}";
-    maintainers = with maintainers; [ oxalica ];
+    maintainers = with maintainers; [ oxalica psydvl ];
   };
 }
diff --git a/pkgs/applications/networking/instant-messengers/telegram/tdesktop/update.py b/pkgs/applications/networking/instant-messengers/telegram/tdesktop/update.py
index d6fc4829124f..e88f5d039e44 100755
--- a/pkgs/applications/networking/instant-messengers/telegram/tdesktop/update.py
+++ b/pkgs/applications/networking/instant-messengers/telegram/tdesktop/update.py
@@ -66,6 +66,10 @@ if __name__ == "__main__":
     tdesktop_version = tdesktop_tag.lstrip('v')
     tdesktop_hash = nix_prefetch_git('https://github.com/telegramdesktop/tdesktop.git', tdesktop_tag)
     update_file('default.nix', tdesktop_version, tdesktop_hash)
+    tdesktop_beta_tag = github_api_request('repos/telegramdesktop/tdesktop/releases')[0]['tag_name']
+    tdesktop_beta_version = tdesktop_beta_tag.lstrip('v')
+    tdesktop_beta_hash = nix_prefetch_git('https://github.com/telegramdesktop/tdesktop.git', tdesktop_beta_tag)
+    update_file('beta.nix', tdesktop_beta_version, tdesktop_beta_hash)
     tg_owt_ref = github_api_request('repos/desktop-app/tg_owt/commits/master')['sha']
     tg_owt_version = get_commit_date('desktop-app/tg_owt', tg_owt_ref)
     tg_owt_hash = nix_prefetch_git('https://github.com/desktop-app/tg_owt.git', tg_owt_ref)
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index d5d828bf7d1f..c6ee97ba723f 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -29292,6 +29292,10 @@ with pkgs;
     abseil-cpp = abseil-cpp_202111;
   };
 
+  tdesktop-beta = libsForQt5.callPackage ../applications/networking/instant-messengers/telegram/tdesktop/beta.nix {
+    abseil-cpp = abseil-cpp_202111;
+  };
+
   tektoncd-cli = callPackage ../applications/networking/cluster/tektoncd-cli { };
 
   telegram-cli = callPackage ../applications/networking/instant-messengers/telegram/telegram-cli { };
