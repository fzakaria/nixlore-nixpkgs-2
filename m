From: "happysalada" <raphael@megzari.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lemmy: fix update.sh script
Date: Thu, 21 Apr 2022 01:44:58 +0000
Message-ID: <169507.patch.0adba6f0c5fb@nixpkgs.nixlore.dev>
In-Reply-To: <169507@nixpkgs.nixlore.dev>
References: <169507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169507/commits/0adba6f0c5fbe9d251582cc39b6e3ad086e9f1a7
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/web-apps/lemmy/update.sh | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/servers/web-apps/lemmy/update.sh b/pkgs/servers/web-apps/lemmy/update.sh
index 62159618ce2f..ebe46e97a294 100755
--- a/pkgs/servers/web-apps/lemmy/update.sh
+++ b/pkgs/servers/web-apps/lemmy/update.sh
@@ -3,6 +3,8 @@
 
 # TODO set to `verbose` or `extdebug` once implemented in oil
 shopt --set xtrace
+# we need failures inside of command subs to get the correct dependency sha256
+shopt --unset inherit_errexit
 
 const directory = $(dirname $0 | xargs realpath)
 const owner = "LemmyNet"
