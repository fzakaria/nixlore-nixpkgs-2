From: "Ingo Blechschmidt" <iblech@web.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nixosTests.ejabberd: give ejabberd more time to start up
Date: Mon, 15 Jun 2020 10:15:30 +0000
Message-ID: <90462.patch.128dc632c92d@nixpkgs.nixlore.dev>
In-Reply-To: <90462@nixpkgs.nixlore.dev>
References: <90462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90462/commits/128dc632c92dcff6acc7dc9e7dfe08bb4209d0c8
X-GitHub-Login: iblech
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/xmpp/ejabberd.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/tests/xmpp/ejabberd.nix b/nixos/tests/xmpp/ejabberd.nix
index 189b26747974..89aa873e0e7a 100644
--- a/nixos/tests/xmpp/ejabberd.nix
+++ b/nixos/tests/xmpp/ejabberd.nix
@@ -251,6 +251,7 @@ import ../make-test-python.nix ({ pkgs, ... }: {
     ejabberd_prefix = "su ejabberd -s $(which ejabberdctl) "
 
     server.wait_for_unit("ejabberd.service")
+    server.sleep(15)
 
     assert "status: started" in server.succeed(ejabberd_prefix + "status")
 
