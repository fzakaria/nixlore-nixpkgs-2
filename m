From: "Linus Heckemann" <git@sphalerite.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/7] hydra: don't force HYDRA_RELEASE
Date: Tue, 15 Feb 2022 19:53:05 +0000
Message-ID: <160202.patch.c0098027761b@nixpkgs.nixlore.dev>
In-Reply-To: <160202@nixpkgs.nixlore.dev>
References: <160202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160202/commits/c0098027761b8053ddd4c00fc5b32c38b3c10457
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/misc/hydra/common.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/tools/misc/hydra/common.nix b/pkgs/development/tools/misc/hydra/common.nix
index 9f720bfb53b4..72f700ada783 100644
--- a/pkgs/development/tools/misc/hydra/common.nix
+++ b/pkgs/development/tools/misc/hydra/common.nix
@@ -218,7 +218,7 @@ else
           wrapProgram $i \
               --prefix PERL5LIB ':' $out/libexec/hydra/lib:$PERL5LIB \
               --prefix PATH ':' $out/bin:$hydraPath \
-              --set HYDRA_RELEASE ${version} \
+              --set-default HYDRA_RELEASE ${version} \
               --set HYDRA_HOME $out/libexec/hydra \
               --set NIX_RELEASE ${nix.name or "unknown"}
       done
