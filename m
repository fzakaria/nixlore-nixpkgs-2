From: "David Arnold" <dgx.arnold@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/test: some test fixes in succession of #125992
Date: Fri, 20 Aug 2021 18:20:22 +0000
Message-ID: <134984.patch.c1fcae3e8807@nixpkgs.nixlore.dev>
In-Reply-To: <134984@nixpkgs.nixlore.dev>
References: <134984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134984/commits/c1fcae3e8807991407a063a5e6dc3e71b85da8a7
X-GitHub-Login: blaggacao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/postgresql.nix               | 1 +
 nixos/tests/turbovnc-headless-server.nix | 1 +
 2 files changed, 2 insertions(+)

diff --git a/nixos/tests/postgresql.nix b/nixos/tests/postgresql.nix
index 4e5f92169671..2b487c20a625 100644
--- a/nixos/tests/postgresql.nix
+++ b/nixos/tests/postgresql.nix
@@ -61,6 +61,7 @@ let
 
       with subtest("Postgresql survives restart (bug #1735)"):
           machine.shutdown()
+          import time
           time.sleep(2)
           machine.start()
           machine.wait_for_unit("postgresql")
diff --git a/nixos/tests/turbovnc-headless-server.nix b/nixos/tests/turbovnc-headless-server.nix
index 35da9a53d2db..dfa17d65f85e 100644
--- a/nixos/tests/turbovnc-headless-server.nix
+++ b/nixos/tests/turbovnc-headless-server.nix
@@ -57,6 +57,7 @@ import ./make-test-python.nix ({ pkgs, lib, ... }: {
             else:
                 if check_success():
                     return
+            import time
             time.sleep(retry_sleep)
 
         if not check_success():
