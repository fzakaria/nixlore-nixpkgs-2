From: =?utf-8?q?Daniel_=C8=98erb=C4=83nescu?= <daniel@serbanescu.dk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] searx: added StateDirectory instead of user home.
Date: Fri, 26 Jun 2020 10:19:51 +0000
Message-ID: <91587.patch.572af759df70@nixpkgs.nixlore.dev>
In-Reply-To: <91587@nixpkgs.nixlore.dev>
References: <91587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91587/commits/572af759df70c4af03b9eaf029a9bc2e3ae3ef5c
X-GitHub-Login: dasj19
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/searx.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/nixos/modules/services/networking/searx.nix b/nixos/modules/services/networking/searx.nix
index a286e8cbf1b2..c4ab987c7761 100644
--- a/nixos/modules/services/networking/searx.nix
+++ b/nixos/modules/services/networking/searx.nix
@@ -50,8 +50,6 @@ in
    users.users.searx = {
       uid = config.ids.uids.searx;
       description = "Searx user";
-      createHome = true;
-      home = "/var/lib/searx";
     };
 
     users.groups.searx = {
@@ -66,6 +64,7 @@ in
         serviceConfig = {
           User = "searx";
           ExecStart = "${cfg.package}/bin/searx-run";
+          StateDirectory = "searx";
           # Allow running the service on priviledged ports.
           AmbientCapabilities = [ "CAP_NET_BIND_SERVICE" ];
         };
