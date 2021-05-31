From: "Scott Worley" <scottworley@scottworley.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] nixos/tests/wine: Init
Date: Mon, 31 May 2021 19:08:21 +0000
Message-ID: <125118.patch.aa845c31004e@nixpkgs.nixlore.dev>
In-Reply-To: <125118@nixpkgs.nixlore.dev>
References: <125118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125118/commits/aa845c31004ea41d2205dbc5c2954437d374d9d2
X-GitHub-Login: chkno
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/wine.nix | 14 ++++++++++++++
 1 file changed, 14 insertions(+)
 create mode 100644 nixos/tests/wine.nix

diff --git a/nixos/tests/wine.nix b/nixos/tests/wine.nix
new file mode 100644
index 000000000000..29b8c4828083
--- /dev/null
+++ b/nixos/tests/wine.nix
@@ -0,0 +1,14 @@
+import ./make-test-python.nix ({ pkgs, ... }: {
+  name = "wine";
+  meta = with pkgs.lib.maintainers; { maintainers = [ chkno ]; };
+
+  machine = { pkgs, ... }: { environment.systemPackages = [ pkgs.wine ]; };
+
+  testScript = ''
+    machine.wait_for_unit("multi-user.target")
+    greeting = machine.succeed(
+        'wine ${pkgs.pkgsCross.mingw32.hello}/bin/hello.exe'
+    )
+    assert 'Hello, world!' in greeting
+  '';
+})
