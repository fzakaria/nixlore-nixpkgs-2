From: "David Costa" <david@zarel.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/7] nixosTests: non-redundant test names for syncthing
Date: Sun, 11 Dec 2022 17:32:19 +0000
Message-ID: <205653.patch.22e1998cb828@nixpkgs.nixlore.dev>
In-Reply-To: <205653@nixpkgs.nixlore.dev>
References: <205653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205653/commits/22e1998cb82877f3b63f9ca8bfb20e438cf3a235
X-GitHub-Login: zarelit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/all-tests.nix                     |   8 +-
 nixos/tests/syncthing-relay.nix               |  26 ++++
 nixos/tests/syncthing/declarative.nix         | 123 ++++++++++++++++++
 nixos/tests/syncthing/default.nix             |  65 +++++++++
 nixos/tests/syncthing/init.nix                |  31 +++++
 .../tests/syncthing/syncthing-declarative.nix | 123 ------------------
 nixos/tests/syncthing/syncthing-init.nix      |  31 -----
 nixos/tests/syncthing/syncthing-relay.nix     |  26 ----
 nixos/tests/syncthing/syncthing.nix           |  65 ---------
 9 files changed, 249 insertions(+), 249 deletions(-)
 create mode 100644 nixos/tests/syncthing-relay.nix
 create mode 100644 nixos/tests/syncthing/declarative.nix
 create mode 100644 nixos/tests/syncthing/default.nix
 create mode 100644 nixos/tests/syncthing/init.nix
 delete mode 100644 nixos/tests/syncthing/syncthing-declarative.nix
 delete mode 100644 nixos/tests/syncthing/syncthing-init.nix
 delete mode 100644 nixos/tests/syncthing/syncthing-relay.nix
 delete mode 100644 nixos/tests/syncthing/syncthing.nix

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 3a071ccf07a9..05dcf51e74fb 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -604,10 +604,10 @@ in {
   sway = handleTest ./sway.nix {};
   switchTest = handleTest ./switch-test.nix {};
   sympa = handleTest ./sympa.nix {};
-  syncthing = handleTest ./syncthing/syncthing.nix {};
-  syncthing-init = handleTest ./syncthing/syncthing-init.nix {};
-  syncthing-relay = handleTest ./syncthing/syncthing-relay.nix {};
-  syncthing-declarative = handleTest ./syncthing/syncthing-declarative.nix {};
+  syncthing = handleTest ./syncthing {};
+  syncthing-init = handleTest ./syncthing/init.nix {};
+  syncthing-relay = handleTest ./syncthing-relay.nix {};
+  syncthing-declarative = handleTest ./syncthing/declarative.nix {};
   systemd = handleTest ./systemd.nix {};
   systemd-analyze = handleTest ./systemd-analyze.nix {};
   systemd-binfmt = handleTestOn ["x86_64-linux"] ./systemd-binfmt.nix {};
diff --git a/nixos/tests/syncthing-relay.nix b/nixos/tests/syncthing-relay.nix
new file mode 100644
index 000000000000..3d70b1eda7b2
--- /dev/null
+++ b/nixos/tests/syncthing-relay.nix
@@ -0,0 +1,26 @@
+import ./make-test-python.nix ({ lib, pkgs, ... }: {
+  name = "syncthing-relay";
+  meta.maintainers = with pkgs.lib.maintainers; [ delroth ];
+
+  nodes.machine = {
+    environment.systemPackages = [ pkgs.jq ];
+    services.syncthing.relay = {
+      enable = true;
+      providedBy = "nixos-test";
+      pools = [];  # Don't connect to any pool while testing.
+      port = 12345;
+      statusPort = 12346;
+    };
+  };
+
+  testScript = ''
+    machine.wait_for_unit("syncthing-relay.service")
+    machine.wait_for_open_port(12345)
+    machine.wait_for_open_port(12346)
+
+    out = machine.succeed(
+        "curl -sSf http://localhost:12346/status | jq -r '.options.\"provided-by\"'"
+    )
+    assert "nixos-test" in out
+  '';
+})
diff --git a/nixos/tests/syncthing/declarative.nix b/nixos/tests/syncthing/declarative.nix
new file mode 100644
index 000000000000..bbd6db1ed23b
--- /dev/null
+++ b/nixos/tests/syncthing/declarative.nix
@@ -0,0 +1,123 @@
+import ../make-test-python.nix ({ lib, pkgs, ... }:
+  let
+    genNodeId = name: pkgs.runCommand "syncthing-test-certs-${name}" { } ''
+      mkdir -p $out
+      ${pkgs.syncthing}/bin/syncthing generate --config=$out
+      ${pkgs.libxml2}/bin/xmllint --xpath 'string(configuration/device/@id)' $out/config.xml > $out/id
+    '';
+    idA = genNodeId "a";
+    idB = genNodeId "b";
+    idC = genNodeId "c";
+    testPasswordFile = pkgs.writeText "syncthing-test-password" "it's a secret";
+  in
+  {
+    name = "syncthing";
+    meta.maintainers = with pkgs.lib.maintainers; [ zarelit ];
+
+    nodes = {
+      a = {
+        services.syncthing = {
+          enable = true;
+          openDefaultPorts = true;
+          cert = "${idA}/cert.pem";
+          key = "${idA}/key.pem";
+          devices.b.id = lib.fileContents "${idB}/id";
+          devices.c.id = lib.fileContents "${idC}/id";
+          folders = {
+            foo = {
+              path = "/var/lib/syncthing/foo";
+              devices = [ "b" "c" ];
+            };
+            bar = {
+              path = "/var/lib/syncthing/bar";
+              devices = [ "c" ];
+              encryptionPasswordFiles = {
+                c = "${testPasswordFile}";
+              };
+            };
+          };
+        };
+      };
+      b = {
+        services.syncthing = {
+          enable = true;
+          openDefaultPorts = true;
+          cert = "${idB}/cert.pem";
+          key = "${idB}/key.pem";
+          devices.a.id = lib.fileContents "${idA}/id";
+          devices.c.id = lib.fileContents "${idC}/id";
+          folders = {
+            foo = {
+              path = "/var/lib/syncthing/foo";
+              devices = [ "a" "c" ];
+            };
+            bar = {
+              path = "/var/lib/syncthing/bar";
+              devices = [ "c" ];
+              encryptionPasswordFiles = {
+                c = "${testPasswordFile}";
+              };
+            };
+          };
+        };
+      };
+      c = {
+        services.syncthing = {
+          enable = true;
+          openDefaultPorts = true;
+          cert = "${idC}/cert.pem";
+          key = "${idC}/key.pem";
+          devices.a.id = lib.fileContents "${idA}/id";
+          devices.b.id = lib.fileContents "${idB}/id";
+          folders = {
+            foo = {
+              path = "/var/lib/syncthing/foo";
+              devices = [ "a" "b" ];
+            };
+            bar = {
+              path = "/var/lib/syncthing/bar";
+              devices = [ "a" "b" ];
+              type = "receiveencrypted";
+            };
+          };
+        };
+      };
+    };
+
+    testScript = ''
+      start_all()
+
+      a.wait_for_unit("syncthing.service")
+      b.wait_for_unit("syncthing.service")
+      c.wait_for_unit("syncthing.service")
+      a.wait_for_open_port(22000)
+      b.wait_for_open_port(22000)
+      c.wait_for_open_port(22000)
+
+      a.wait_for_file("/var/lib/syncthing/foo")
+      b.wait_for_file("/var/lib/syncthing/foo")
+      c.wait_for_file("/var/lib/syncthing/foo")
+
+      a.succeed("echo a2bc > /var/lib/syncthing/foo/a2bc")
+      b.succeed("echo b2ac > /var/lib/syncthing/foo/b2ac")
+
+      a.wait_for_file("/var/lib/syncthing/foo/b2ac")
+      b.wait_for_file("/var/lib/syncthing/foo/a2bc")
+      c.wait_for_file("/var/lib/syncthing/foo/b2ac")
+      c.wait_for_file("/var/lib/syncthing/foo/a2bc")
+
+      # Foo on C is trusted, check content of file matches
+      c.succeed("grep a2bc /var/lib/syncthing/foo/a2bc")
+      c.succeed("grep b2ac /var/lib/syncthing/foo/b2ac")
+
+      # Write something in Bar
+      a.succeed("echo plaincontent > /var/lib/syncthing/bar/plainname")
+
+      # B should be able to decrypt, check that content of file matches
+      b.wait_for_file("/var/lib/syncthing/bar/plainname")
+      b.succeed("grep plaincontent /var/lib/syncthing/bar/plainname")
+
+      # Bar on C is untrusted, check that content is not in cleartext
+      c.fail("grep -R plaincontent /var/lib/syncthing/bar")
+    '';
+  })
diff --git a/nixos/tests/syncthing/default.nix b/nixos/tests/syncthing/default.nix
new file mode 100644
index 000000000000..996ceb9c24c7
--- /dev/null
+++ b/nixos/tests/syncthing/default.nix
@@ -0,0 +1,65 @@
+import ../make-test-python.nix ({ lib, pkgs, ... }: {
+  name = "syncthing";
+  meta.maintainers = with pkgs.lib.maintainers; [ chkno ];
+
+  nodes = rec {
+    a = {
+      environment.systemPackages = with pkgs; [ curl libxml2 syncthing ];
+      services.syncthing = {
+        enable = true;
+        openDefaultPorts = true;
+      };
+    };
+    b = a;
+  };
+
+  testScript = ''
+    import json
+    import shlex
+
+    confdir = "/var/lib/syncthing/.config/syncthing"
+
+
+    def addPeer(host, name, deviceID):
+        APIKey = host.succeed(
+            "xmllint --xpath 'string(configuration/gui/apikey)' %s/config.xml" % confdir
+        ).strip()
+        oldConf = host.succeed(
+            "curl -Ssf -H 'X-API-Key: %s' 127.0.0.1:8384/rest/config" % APIKey
+        )
+        conf = json.loads(oldConf)
+        conf["devices"].append({"deviceID": deviceID, "id": name})
+        conf["folders"].append(
+            {
+                "devices": [{"deviceID": deviceID}],
+                "id": "foo",
+                "path": "/var/lib/syncthing/foo",
+                "rescanIntervalS": 1,
+            }
+        )
+        newConf = json.dumps(conf)
+        host.succeed(
+            "curl -Ssf -H 'X-API-Key: %s' 127.0.0.1:8384/rest/config -X PUT -d %s"
+            % (APIKey, shlex.quote(newConf))
+        )
+
+
+    start_all()
+    a.wait_for_unit("syncthing.service")
+    b.wait_for_unit("syncthing.service")
+    a.wait_for_open_port(22000)
+    b.wait_for_open_port(22000)
+
+    aDeviceID = a.succeed("syncthing -home=%s -device-id" % confdir).strip()
+    bDeviceID = b.succeed("syncthing -home=%s -device-id" % confdir).strip()
+    addPeer(a, "b", bDeviceID)
+    addPeer(b, "a", aDeviceID)
+
+    a.wait_for_file("/var/lib/syncthing/foo")
+    b.wait_for_file("/var/lib/syncthing/foo")
+    a.succeed("echo a2b > /var/lib/syncthing/foo/a2b")
+    b.succeed("echo b2a > /var/lib/syncthing/foo/b2a")
+    a.wait_for_file("/var/lib/syncthing/foo/b2a")
+    b.wait_for_file("/var/lib/syncthing/foo/a2b")
+  '';
+})
diff --git a/nixos/tests/syncthing/init.nix b/nixos/tests/syncthing/init.nix
new file mode 100644
index 000000000000..af065d1151ab
--- /dev/null
+++ b/nixos/tests/syncthing/init.nix
@@ -0,0 +1,31 @@
+import ../make-test-python.nix ({ lib, pkgs, ... }: let
+
+  testId = "7CFNTQM-IMTJBHJ-3UWRDIU-ZGQJFR6-VCXZ3NB-XUH3KZO-N52ITXR-LAIYUAU";
+
+in {
+  name = "syncthing-init";
+  meta.maintainers = with pkgs.lib.maintainers; [ lassulus ];
+
+  nodes.machine = {
+    services.syncthing = {
+      enable = true;
+      devices.testDevice = {
+        id = testId;
+      };
+      folders.testFolder = {
+        path = "/tmp/test";
+        devices = [ "testDevice" ];
+      };
+      extraOptions.gui.user = "guiUser";
+    };
+  };
+
+  testScript = ''
+    machine.wait_for_unit("syncthing-init.service")
+    config = machine.succeed("cat /var/lib/syncthing/.config/syncthing/config.xml")
+
+    assert "testFolder" in config
+    assert "${testId}" in config
+    assert "guiUser" in config
+  '';
+})
diff --git a/nixos/tests/syncthing/syncthing-declarative.nix b/nixos/tests/syncthing/syncthing-declarative.nix
deleted file mode 100644
index bbd6db1ed23b..000000000000
--- a/nixos/tests/syncthing/syncthing-declarative.nix
+++ /dev/null
@@ -1,123 +0,0 @@
-import ../make-test-python.nix ({ lib, pkgs, ... }:
-  let
-    genNodeId = name: pkgs.runCommand "syncthing-test-certs-${name}" { } ''
-      mkdir -p $out
-      ${pkgs.syncthing}/bin/syncthing generate --config=$out
-      ${pkgs.libxml2}/bin/xmllint --xpath 'string(configuration/device/@id)' $out/config.xml > $out/id
-    '';
-    idA = genNodeId "a";
-    idB = genNodeId "b";
-    idC = genNodeId "c";
-    testPasswordFile = pkgs.writeText "syncthing-test-password" "it's a secret";
-  in
-  {
-    name = "syncthing";
-    meta.maintainers = with pkgs.lib.maintainers; [ zarelit ];
-
-    nodes = {
-      a = {
-        services.syncthing = {
-          enable = true;
-          openDefaultPorts = true;
-          cert = "${idA}/cert.pem";
-          key = "${idA}/key.pem";
-          devices.b.id = lib.fileContents "${idB}/id";
-          devices.c.id = lib.fileContents "${idC}/id";
-          folders = {
-            foo = {
-              path = "/var/lib/syncthing/foo";
-              devices = [ "b" "c" ];
-            };
-            bar = {
-              path = "/var/lib/syncthing/bar";
-              devices = [ "c" ];
-              encryptionPasswordFiles = {
-                c = "${testPasswordFile}";
-              };
-            };
-          };
-        };
-      };
-      b = {
-        services.syncthing = {
-          enable = true;
-          openDefaultPorts = true;
-          cert = "${idB}/cert.pem";
-          key = "${idB}/key.pem";
-          devices.a.id = lib.fileContents "${idA}/id";
-          devices.c.id = lib.fileContents "${idC}/id";
-          folders = {
-            foo = {
-              path = "/var/lib/syncthing/foo";
-              devices = [ "a" "c" ];
-            };
-            bar = {
-              path = "/var/lib/syncthing/bar";
-              devices = [ "c" ];
-              encryptionPasswordFiles = {
-                c = "${testPasswordFile}";
-              };
-            };
-          };
-        };
-      };
-      c = {
-        services.syncthing = {
-          enable = true;
-          openDefaultPorts = true;
-          cert = "${idC}/cert.pem";
-          key = "${idC}/key.pem";
-          devices.a.id = lib.fileContents "${idA}/id";
-          devices.b.id = lib.fileContents "${idB}/id";
-          folders = {
-            foo = {
-              path = "/var/lib/syncthing/foo";
-              devices = [ "a" "b" ];
-            };
-            bar = {
-              path = "/var/lib/syncthing/bar";
-              devices = [ "a" "b" ];
-              type = "receiveencrypted";
-            };
-          };
-        };
-      };
-    };
-
-    testScript = ''
-      start_all()
-
-      a.wait_for_unit("syncthing.service")
-      b.wait_for_unit("syncthing.service")
-      c.wait_for_unit("syncthing.service")
-      a.wait_for_open_port(22000)
-      b.wait_for_open_port(22000)
-      c.wait_for_open_port(22000)
-
-      a.wait_for_file("/var/lib/syncthing/foo")
-      b.wait_for_file("/var/lib/syncthing/foo")
-      c.wait_for_file("/var/lib/syncthing/foo")
-
-      a.succeed("echo a2bc > /var/lib/syncthing/foo/a2bc")
-      b.succeed("echo b2ac > /var/lib/syncthing/foo/b2ac")
-
-      a.wait_for_file("/var/lib/syncthing/foo/b2ac")
-      b.wait_for_file("/var/lib/syncthing/foo/a2bc")
-      c.wait_for_file("/var/lib/syncthing/foo/b2ac")
-      c.wait_for_file("/var/lib/syncthing/foo/a2bc")
-
-      # Foo on C is trusted, check content of file matches
-      c.succeed("grep a2bc /var/lib/syncthing/foo/a2bc")
-      c.succeed("grep b2ac /var/lib/syncthing/foo/b2ac")
-
-      # Write something in Bar
-      a.succeed("echo plaincontent > /var/lib/syncthing/bar/plainname")
-
-      # B should be able to decrypt, check that content of file matches
-      b.wait_for_file("/var/lib/syncthing/bar/plainname")
-      b.succeed("grep plaincontent /var/lib/syncthing/bar/plainname")
-
-      # Bar on C is untrusted, check that content is not in cleartext
-      c.fail("grep -R plaincontent /var/lib/syncthing/bar")
-    '';
-  })
diff --git a/nixos/tests/syncthing/syncthing-init.nix b/nixos/tests/syncthing/syncthing-init.nix
deleted file mode 100644
index af065d1151ab..000000000000
--- a/nixos/tests/syncthing/syncthing-init.nix
+++ /dev/null
@@ -1,31 +0,0 @@
-import ../make-test-python.nix ({ lib, pkgs, ... }: let
-
-  testId = "7CFNTQM-IMTJBHJ-3UWRDIU-ZGQJFR6-VCXZ3NB-XUH3KZO-N52ITXR-LAIYUAU";
-
-in {
-  name = "syncthing-init";
-  meta.maintainers = with pkgs.lib.maintainers; [ lassulus ];
-
-  nodes.machine = {
-    services.syncthing = {
-      enable = true;
-      devices.testDevice = {
-        id = testId;
-      };
-      folders.testFolder = {
-        path = "/tmp/test";
-        devices = [ "testDevice" ];
-      };
-      extraOptions.gui.user = "guiUser";
-    };
-  };
-
-  testScript = ''
-    machine.wait_for_unit("syncthing-init.service")
-    config = machine.succeed("cat /var/lib/syncthing/.config/syncthing/config.xml")
-
-    assert "testFolder" in config
-    assert "${testId}" in config
-    assert "guiUser" in config
-  '';
-})
diff --git a/nixos/tests/syncthing/syncthing-relay.nix b/nixos/tests/syncthing/syncthing-relay.nix
deleted file mode 100644
index 0993aea79685..000000000000
--- a/nixos/tests/syncthing/syncthing-relay.nix
+++ /dev/null
@@ -1,26 +0,0 @@
-import ../make-test-python.nix ({ lib, pkgs, ... }: {
-  name = "syncthing-relay";
-  meta.maintainers = with pkgs.lib.maintainers; [ delroth ];
-
-  nodes.machine = {
-    environment.systemPackages = [ pkgs.jq ];
-    services.syncthing.relay = {
-      enable = true;
-      providedBy = "nixos-test";
-      pools = [];  # Don't connect to any pool while testing.
-      port = 12345;
-      statusPort = 12346;
-    };
-  };
-
-  testScript = ''
-    machine.wait_for_unit("syncthing-relay.service")
-    machine.wait_for_open_port(12345)
-    machine.wait_for_open_port(12346)
-
-    out = machine.succeed(
-        "curl -sSf http://localhost:12346/status | jq -r '.options.\"provided-by\"'"
-    )
-    assert "nixos-test" in out
-  '';
-})
diff --git a/nixos/tests/syncthing/syncthing.nix b/nixos/tests/syncthing/syncthing.nix
deleted file mode 100644
index 996ceb9c24c7..000000000000
--- a/nixos/tests/syncthing/syncthing.nix
+++ /dev/null
@@ -1,65 +0,0 @@
-import ../make-test-python.nix ({ lib, pkgs, ... }: {
-  name = "syncthing";
-  meta.maintainers = with pkgs.lib.maintainers; [ chkno ];
-
-  nodes = rec {
-    a = {
-      environment.systemPackages = with pkgs; [ curl libxml2 syncthing ];
-      services.syncthing = {
-        enable = true;
-        openDefaultPorts = true;
-      };
-    };
-    b = a;
-  };
-
-  testScript = ''
-    import json
-    import shlex
-
-    confdir = "/var/lib/syncthing/.config/syncthing"
-
-
-    def addPeer(host, name, deviceID):
-        APIKey = host.succeed(
-            "xmllint --xpath 'string(configuration/gui/apikey)' %s/config.xml" % confdir
-        ).strip()
-        oldConf = host.succeed(
-            "curl -Ssf -H 'X-API-Key: %s' 127.0.0.1:8384/rest/config" % APIKey
-        )
-        conf = json.loads(oldConf)
-        conf["devices"].append({"deviceID": deviceID, "id": name})
-        conf["folders"].append(
-            {
-                "devices": [{"deviceID": deviceID}],
-                "id": "foo",
-                "path": "/var/lib/syncthing/foo",
-                "rescanIntervalS": 1,
-            }
-        )
-        newConf = json.dumps(conf)
-        host.succeed(
-            "curl -Ssf -H 'X-API-Key: %s' 127.0.0.1:8384/rest/config -X PUT -d %s"
-            % (APIKey, shlex.quote(newConf))
-        )
-
-
-    start_all()
-    a.wait_for_unit("syncthing.service")
-    b.wait_for_unit("syncthing.service")
-    a.wait_for_open_port(22000)
-    b.wait_for_open_port(22000)
-
-    aDeviceID = a.succeed("syncthing -home=%s -device-id" % confdir).strip()
-    bDeviceID = b.succeed("syncthing -home=%s -device-id" % confdir).strip()
-    addPeer(a, "b", bDeviceID)
-    addPeer(b, "a", aDeviceID)
-
-    a.wait_for_file("/var/lib/syncthing/foo")
-    b.wait_for_file("/var/lib/syncthing/foo")
-    a.succeed("echo a2b > /var/lib/syncthing/foo/a2b")
-    b.succeed("echo b2a > /var/lib/syncthing/foo/b2a")
-    a.wait_for_file("/var/lib/syncthing/foo/b2a")
-    b.wait_for_file("/var/lib/syncthing/foo/a2b")
-  '';
-})
