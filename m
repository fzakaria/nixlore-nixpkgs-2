From: "Franc[e]sco" <lolisamurai@tfwno.gf>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] services.dendrite: change ExecStartPre to a list
Date: Tue, 21 Jun 2022 13:48:10 +0000
Message-ID: <178447.patch.7cee18eef353@nixpkgs.nixlore.dev>
In-Reply-To: <178447@nixpkgs.nixlore.dev>
References: <178447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178447/commits/7cee18eef3538478cffd8da3779215e9315aaab4
X-GitHub-Login: Francesco149
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/matrix/dendrite.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/matrix/dendrite.nix b/nixos/modules/services/matrix/dendrite.nix
index 54052084b337..78239c4f37be 100644
--- a/nixos/modules/services/matrix/dendrite.nix
+++ b/nixos/modules/services/matrix/dendrite.nix
@@ -271,11 +271,11 @@ in
         LimitNOFILE = 65535;
         EnvironmentFile = lib.mkIf (cfg.environmentFile != null) cfg.environmentFile;
         LoadCredential = cfg.loadCredential;
-        ExecStartPre = ''
+        ExecStartPre = [''
           ${pkgs.envsubst}/bin/envsubst \
             -i ${configurationYaml} \
             -o /run/dendrite/dendrite.yaml
-        '';
+        ''];
         ExecStart = lib.strings.concatStringsSep " " ([
           "${pkgs.dendrite}/bin/dendrite-monolith-server"
           "--config /run/dendrite/dendrite.yaml"
