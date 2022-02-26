From: "Nick Cao" <nickcao@nichi.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hydra-unstable: fixup eval.patch
Date: Sat, 26 Feb 2022 05:55:59 +0000
Message-ID: <161924.patch.192eb5d89603@nixpkgs.nixlore.dev>
In-Reply-To: <161924@nixpkgs.nixlore.dev>
References: <161924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161924/commits/192eb5d89603b16cd8c4b0c0326fbec89379b391
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/misc/hydra/eval.patch | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/tools/misc/hydra/eval.patch b/pkgs/development/tools/misc/hydra/eval.patch
index 5e156be16e31..a1b7599cc2b4 100644
--- a/pkgs/development/tools/misc/hydra/eval.patch
+++ b/pkgs/development/tools/misc/hydra/eval.patch
@@ -5,7 +5,7 @@
  static std::string queryMetaStrings(EvalState & state, DrvInfo & drv, const string & name, const string & subAttribute)
  {
 -    Strings res;
-+    list<std::string_view> res;
++    std::list<std::string_view> res;
      std::function<void(Value & v)> rec;
  
      rec = [&](Value & v) {
