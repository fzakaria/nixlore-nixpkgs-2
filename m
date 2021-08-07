From: "Elis Hirwing" <elis@hirwing.se>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] nixos/tests: Init FreshRSS tests
Date: Sat, 07 Aug 2021 17:45:16 +0000
Message-ID: <133035.patch.7781667654c4@nixpkgs.nixlore.dev>
In-Reply-To: <133035@nixpkgs.nixlore.dev>
References: <133035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133035/commits/7781667654c4da7f802aa1a3601e7abccecb65c1
X-GitHub-Login: etu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/all-tests.nix         |  1 +
 nixos/tests/freshrss.nix          | 20 ++++++++++++++++++++
 pkgs/servers/freshrss/default.nix |  4 +++-
 3 files changed, 24 insertions(+), 1 deletion(-)
 create mode 100644 nixos/tests/freshrss.nix

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 5158bc681e08..87b09aa85346 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -166,6 +166,7 @@ in
   fluidd = handleTest ./fluidd.nix {};
   fontconfig-default-fonts = handleTest ./fontconfig-default-fonts.nix {};
   freeswitch = handleTest ./freeswitch.nix {};
+  freshrss = handleTest ./freshrss.nix {};
   frr = handleTest ./frr.nix {};
   fsck = handleTest ./fsck.nix {};
   ft2-clone = handleTest ./ft2-clone.nix {};
diff --git a/nixos/tests/freshrss.nix b/nixos/tests/freshrss.nix
new file mode 100644
index 000000000000..1f822d5691f3
--- /dev/null
+++ b/nixos/tests/freshrss.nix
@@ -0,0 +1,20 @@
+import ./make-test-python.nix ({ lib, pkgs, ... }: {
+  name = "freshrss";
+  meta.maintainers = with lib.maintainers; [ etu ];
+
+  machine = { ... }: {
+    services.freshrss.enable = true;
+  };
+
+  testScript = ''
+    machine.wait_for_unit("multi-user.target")
+    machine.wait_for_open_port(80)
+
+    response = machine.succeed("curl -vvv -s -H 'Host: freshrss' http://127.0.0.1:80/")
+    assert "<title>FreshRSS</title>" in response, "Title not found on page"
+    assert '<meta http-equiv="Refresh" content="0; url=i/" />' in response, "Redirect to install not found on page"
+
+    response = machine.succeed("curl -vvv -s -H 'Host: freshrss' http://127.0.0.1:80/i/")
+    assert '<title>Installation · FreshRSS</title>' in response, "Installation page didn't load successfully"
+  '';
+})
diff --git a/pkgs/servers/freshrss/default.nix b/pkgs/servers/freshrss/default.nix
index a922f175f627..8f1639d7dc69 100644
--- a/pkgs/servers/freshrss/default.nix
+++ b/pkgs/servers/freshrss/default.nix
@@ -1,4 +1,4 @@
-{ stdenv, lib, fetchFromGitHub }:
+{ stdenv, lib, fetchFromGitHub, nixosTests }:
 
 let
   pname = "FreshRSS";
@@ -14,6 +14,8 @@ stdenv.mkDerivation {
     sha256 = "189rwfpp5chv11p12bkyr64wpxap03gkhim90vm961qnixbypbdw";
   };
 
+  passthru.tests = nixosTests.freshrss;
+
   # There's nothing to build.
   dontBuild = true;
 
