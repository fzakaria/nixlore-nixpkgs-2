From: "Alexandre Macabies" <web+oss@zopieux.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/hastygram: new module
Date: Fri, 22 Jan 2021 18:23:52 +0000
Message-ID: <110523.patch.6c4e61fd1d72@nixpkgs.nixlore.dev>
In-Reply-To: <110523@nixpkgs.nixlore.dev>
References: <110523@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110523/commits/6c4e61fd1d72c933882961f40d5b4abd5502ddf8
X-GitHub-Login: zopieux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/module-list.nix                 |  1 +
 nixos/modules/services/web-apps/hastygram.nix | 55 +++++++++++++++++++
 nixos/tests/all-tests.nix                     |  1 +
 nixos/tests/hastygram.nix                     | 33 +++++++++++
 4 files changed, 90 insertions(+)
 create mode 100644 nixos/modules/services/web-apps/hastygram.nix
 create mode 100644 nixos/tests/hastygram.nix

diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index a71c804428da..3b6d439bdca2 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -873,6 +873,7 @@
   ./services/web-apps/gerrit.nix
   ./services/web-apps/gotify-server.nix
   ./services/web-apps/grocy.nix
+  ./services/web-apps/hastygram.nix
   ./services/web-apps/hedgedoc.nix
   ./services/web-apps/icingaweb2/icingaweb2.nix
   ./services/web-apps/icingaweb2/module-monitoring.nix
diff --git a/nixos/modules/services/web-apps/hastygram.nix b/nixos/modules/services/web-apps/hastygram.nix
new file mode 100644
index 000000000000..38fec161237d
--- /dev/null
+++ b/nixos/modules/services/web-apps/hastygram.nix
@@ -0,0 +1,55 @@
+{config, lib, pkgs, ... }:
+
+let
+  cfg = config.services.hastygram;
+
+  pythonEnv = pkgs.python3.withPackages (ps: with ps; [
+    # FastAPI-recommended Gunicorn worker.
+    uvicorn
+    # UWSGI web server.
+    gunicorn
+    # The wastygram web app itself.
+    hastygram
+  ]);
+
+  configFlag = lib.optionalString (cfg.extraConfig != null)
+    (let file = pkgs.writeText "hastygram.py" cfg.extraConfig; in "--config ${file}");
+
+in {
+
+  options.services.hastygram = {
+    enable = lib.mkEnableOption "lightweight Instagram frontend";
+
+    extraConfig = lib.mkOption {
+      type = lib.types.nullOr lib.types.lines;
+      description = "Optional Gunicorn configuration file to use";
+      default = ''
+        bind = "unix:/run/hastygram/hastygram.sock"
+        workers = 4
+      '';
+      example = ''
+        bind = "127.0.0.1:8000"
+        workers = 2
+      '';
+    };
+  };
+
+  config = lib.mkIf cfg.enable {
+
+    systemd.services.hastygram = {
+      wantedBy = [ "multi-user.target" ];
+      after = [ "network.target" ];
+      description = "Lighweight Instagram frontend";
+      serviceConfig = {
+        ExecStart = "${pythonEnv}/bin/gunicorn -k uvicorn.workers.UvicornWorker ${configFlag} hastygram.app:app";
+        ExecReload = "${pkgs.coreutils}/bin/kill -s HUP $MAINPID";
+        Restart = "on-failure";
+        RuntimeDirectory = "hastygram";
+        RuntimeDirectoryMode = "0755";
+        DynamicUser = true;
+      };
+    };
+
+  };
+
+}
diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 7d83b952f948..b144878df3e1 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -146,6 +146,7 @@ in
   handbrake = handleTestOn ["x86_64-linux"] ./handbrake.nix {};
   haproxy = handleTest ./haproxy.nix {};
   hardened = handleTest ./hardened.nix {};
+  hastygram = handleTest ./hastygram.nix {};
   hedgedoc = handleTest ./hedgedoc.nix {};
   installed-tests = pkgs.recurseIntoAttrs (handleTest ./installed-tests {});
   oci-containers = handleTestOn ["x86_64-linux"] ./oci-containers.nix {};
diff --git a/nixos/tests/hastygram.nix b/nixos/tests/hastygram.nix
new file mode 100644
index 000000000000..21c76cc00f43
--- /dev/null
+++ b/nixos/tests/hastygram.nix
@@ -0,0 +1,33 @@
+import ./make-test-python.nix ({ pkgs, lib, ... }: {
+  name = "hastygram";
+  meta.maintainers = with lib.maintainers; [ zopieux ];
+
+  machine =
+    { ... }:
+    { services.hastygram.enable = true;
+      services.hastygram.extraConfig = ''
+        workers = 1
+        bind = "unix:/run/hastygram/hastygram.sock"
+      '';
+
+      services.nginx.enable = true;
+      services.nginx.virtualHosts.localhost = {
+        enableACME = false;
+        forceSSL = false;
+        locations."/_".proxyPass = "http://unix:/run/hastygram/hastygram.sock";
+        locations."/".root = "${pkgs.python3Packages.hastygram}/frontend";
+      };
+    };
+
+  testScript = ''
+    start_all()
+
+    machine.wait_for_unit("hastygram.service")
+    machine.wait_for_unit("nginx.service")
+    machine.wait_for_file("/run/hastygram/hastygram.sock")
+
+    assert "<title>hastygram" in machine.succeed("curl http://localhost/")
+    assert "Server Error" in machine.succeed("curl http://localhost/_/authenticate")
+    machine.succeed("curl -o /dev/null http://localhost/icon-512.png")
+  '';
+})
