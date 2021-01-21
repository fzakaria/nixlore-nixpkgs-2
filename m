From: "Peter Woodman" <peter@shortbus.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] alsaLib: explainer for DL_ORIGIN patch
Date: Thu, 21 Jan 2021 23:36:20 +0000
Message-ID: <110413.patch.a81b389c5a8c@nixpkgs.nixlore.dev>
In-Reply-To: <110413@nixpkgs.nixlore.dev>
References: <110413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110413/commits/a81b389c5a8cf905431880af992678d672d12b38
X-GitHub-Login: pjjw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/alsa-lib/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/os-specific/linux/alsa-lib/default.nix b/pkgs/os-specific/linux/alsa-lib/default.nix
index 6bd6981c0b9a..2511c88f3f1b 100644
--- a/pkgs/os-specific/linux/alsa-lib/default.nix
+++ b/pkgs/os-specific/linux/alsa-lib/default.nix
@@ -13,6 +13,8 @@ stdenv.mkDerivation rec {
     ./alsa-plugin-conf-multilib.patch
     (fetchpatch {
       # plucked from upstream master, delete in next release
+      # without this patch alsa 1.2.4 fails to compile against musl-libc
+      # due to an overly conservative ifdef gate in a new feature
       name = "fix-dlo.patch";
       url = "https://github.com/alsa-project/alsa-lib/commit/ad8c8e5503980295dd8e5e54a6285d2d7e32eb1e.patch";
       sha256 = "QQP4C1dSnJP1MNKt2el7Wn3KmtwtYzvyIHWdrHs+Jw4=";
