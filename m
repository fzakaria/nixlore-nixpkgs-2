From: "adisbladis" <adisbladis@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] lemmy-{server,ui}: Use tag to get latest release for both server and ui
Date: Sat, 15 Jul 2023 08:27:36 +0000
Message-ID: <243608.patch.ced78b333914@nixpkgs.nixlore.dev>
In-Reply-To: <243608@nixpkgs.nixlore.dev>
References: <243608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243608/commits/ced78b33391473d6ba97756ea8f50e6498368cd1
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/web-apps/lemmy/update.py | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/servers/web-apps/lemmy/update.py b/pkgs/servers/web-apps/lemmy/update.py
index 076f7e754f64..95bd59dec3fe 100755
--- a/pkgs/servers/web-apps/lemmy/update.py
+++ b/pkgs/servers/web-apps/lemmy/update.py
@@ -167,7 +167,7 @@ def make_ui_pin(pin: Pin, package_json: str, attr: str) -> None:
 
 if __name__ == "__main__":
     # Get server version
-    server_version = get_latest_release(OWNER, SERVER_REPO)
+    server_version = get_latest_tag(OWNER, SERVER_REPO)
 
     # Get UI version (not always the same as lemmy-server)
     ui_version = get_latest_tag(OWNER, UI_REPO)
