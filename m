From: "Marcus Crestani" <marcus.crestani@active-group.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] msmtp: Fix `can't find the msmtp executable` when running `msmtpq`.
Date: Fri, 26 Aug 2022 09:28:57 +0000
Message-ID: <188379.patch.959e082150fa@nixpkgs.nixlore.dev>
In-Reply-To: <188379@nixpkgs.nixlore.dev>
References: <188379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188379/commits/959e082150fa8c481e25228acc6fc572236635e5
X-GitHub-Login: cresh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/msmtp/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/networking/msmtp/default.nix b/pkgs/applications/networking/msmtp/default.nix
index 8006d81c9298..5703bb3a8d62 100644
--- a/pkgs/applications/networking/msmtp/default.nix
+++ b/pkgs/applications/networking/msmtp/default.nix
@@ -109,8 +109,9 @@ let
         ] ++ optionals withSystemd [
           "cannot:${getBin systemd}/bin/systemd-cat"
         ];
-        fix."$MSMTP" = [ "msmtp" ];
+        fix."$MSMTP" = [ "${getBin binaries}/bin/msmtp" ];
         fake.external = [ "ping" ]
+          ++ [ "${getBin binaries}/bin/msmtp" ]
           ++ optionals (!withSystemd) [ "systemd-cat" ];
       };
 
