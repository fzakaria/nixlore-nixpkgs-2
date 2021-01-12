From: "rnhmjoj" <rnhmjoj@inventati.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] nixos/searx: fix for 0.18.0 update
Date: Tue, 12 Jan 2021 13:39:39 +0000
Message-ID: <109114.patch.1013de19f1e1@nixpkgs.nixlore.dev>
In-Reply-To: <109114@nixpkgs.nixlore.dev>
References: <109114@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109114/commits/1013de19f1e1e4235e57c40f3ce3148d0e34fad4
X-GitHub-Login: illustris
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/searx.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/nixos/tests/searx.nix b/nixos/tests/searx.nix
index e5fee3466bfa..31c3c9bdcb21 100644
--- a/nixos/tests/searx.nix
+++ b/nixos/tests/searx.nix
@@ -39,6 +39,9 @@ import ./make-test-python.nix ({ pkgs, ...} :
 
     services.searx = {
       enable = true;
+      # searx refuses to run if unchanged
+      settings.server.secret_key = "somesecret";
+
       runInUwsgi = true;
       uwsgiConfig = {
         # serve using the uwsgi protocol
