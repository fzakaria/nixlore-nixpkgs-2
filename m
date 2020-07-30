From: "Daniel Horecki" <morr@morr.pl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] moinmoin: Fix usage of different root
Date: Thu, 30 Jul 2020 20:36:02 +0000
Message-ID: <94259.patch.f1d3e37bc5ac@nixpkgs.nixlore.dev>
In-Reply-To: <94259@nixpkgs.nixlore.dev>
References: <94259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94259/commits/f1d3e37bc5ac72ba34b0576e3babf294fa195144
X-GitHub-Login: dashmoho
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/web-apps/moinmoin.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/services/web-apps/moinmoin.nix b/nixos/modules/services/web-apps/moinmoin.nix
index dc7abce2a5cb..7ca51368d99e 100644
--- a/nixos/modules/services/web-apps/moinmoin.nix
+++ b/nixos/modules/services/web-apps/moinmoin.nix
@@ -275,6 +275,7 @@ in
             proxy_set_header X-Forwarded-Proto $scheme;
             proxy_set_header X-Forwarded-Host $host;
             proxy_set_header X-Forwarded-Server $host;
+            proxy_set_header SCRIPT_NAME ${w.webLocation};
 
             proxy_pass http://unix:/run/moin/${name}/gunicorn.sock;
           '';
