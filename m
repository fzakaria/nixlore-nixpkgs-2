From: =?utf-8?q?Na=C3=AFm_Favier?= <n@monade.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] maintainers: disallow `noreply.github.com` emails
Date: Thu, 05 Jan 2023 13:50:13 +0000
Message-ID: <209165.patch.93dc2de29a92@nixpkgs.nixlore.dev>
In-Reply-To: <209165@nixpkgs.nixlore.dev>
References: <209165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209165/commits/93dc2de29a92b3bcfb11b3f6a8c8ff8447ad162a
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/tests/maintainers.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/lib/tests/maintainers.nix b/lib/tests/maintainers.nix
index f82b63649b1f..cb1e9ddd5288 100644
--- a/lib/tests/maintainers.nix
+++ b/lib/tests/maintainers.nix
@@ -30,6 +30,8 @@ let
         echo -e "    githubId = $id;\n"
       '' ++ lib.optional (checkedAttrs.email == null && checkedAttrs.github == null && checkedAttrs.matrix == null) ''
         echo ${lib.escapeShellArg (lib.showOption prefix)}': At least one of `email`, `github` or `matrix` must be specified, so that users know how to reach you.'
+      '' ++ lib.optional (checkedAttrs.email != null && lib.hasSuffix "noreply.github.com" checkedAttrs.email) ''
+        echo ${lib.escapeShellArg (lib.showOption prefix)}': If an email address is given, it should allow people to reach you. If you do not want that, you can just provide `github` or `matrix` instead.'
       '';
     in lib.deepSeq checkedAttrs checks;
 
