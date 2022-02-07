From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/7] curl: Use exe shortcut
Date: Mon, 07 Feb 2022 10:41:41 +0000
Message-ID: <158461.patch.950c64719023@nixpkgs.nixlore.dev>
In-Reply-To: <158461@nixpkgs.nixlore.dev>
References: <158461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158461/commits/950c64719023f3914f71375b2a7e2f3c87440b53
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/acme.nix                   | 4 ++--
 nixos/tests/leaps.nix                  | 2 +-
 nixos/tests/magnetico.nix              | 4 ++--
 nixos/tests/podman/dnsname.nix         | 2 +-
 nixos/tests/prometheus-exporters.nix   | 4 ++--
 nixos/tests/searx.nix                  | 6 +++---
 nixos/tests/shadowsocks/common.nix     | 4 ++--
 nixos/tests/systemd-journal.nix        | 2 +-
 pkgs/tools/networking/curl/default.nix | 1 +
 9 files changed, 15 insertions(+), 14 deletions(-)

diff --git a/nixos/tests/acme.nix b/nixos/tests/acme.nix
index 2dd06a50f40b..8a671c7d7264 100644
--- a/nixos/tests/acme.nix
+++ b/nixos/tests/acme.nix
@@ -9,9 +9,9 @@ import ./make-test-python.nix ({ pkgs, lib, ... }: let
     set -euo pipefail
     echo '[INFO]' "[$2]" 'dns-hook.sh' $*
     if [ "$1" = "present" ]; then
-      ${pkgs.curl}/bin/curl --data '{"host": "'"$2"'", "value": "'"$3"'"}' http://${dnsAddress}:8055/set-txt
+      ${pkgs.curl.exe} --data '{"host": "'"$2"'", "value": "'"$3"'"}' http://${dnsAddress}:8055/set-txt
     else
-      ${pkgs.curl}/bin/curl --data '{"host": "'"$2"'"}' http://${dnsAddress}:8055/clear-txt
+      ${pkgs.curl.exe} --data '{"host": "'"$2"'"}' http://${dnsAddress}:8055/clear-txt
     fi
   '';
 
diff --git a/nixos/tests/leaps.nix b/nixos/tests/leaps.nix
index 5cc387c86a45..2287b6337fe4 100644
--- a/nixos/tests/leaps.nix
+++ b/nixos/tests/leaps.nix
@@ -26,7 +26,7 @@ import ./make-test-python.nix ({ pkgs,  ... }:
       server.wait_for_open_port(6666)
       client.wait_for_unit("network.target")
       assert "leaps" in client.succeed(
-          "${pkgs.curl}/bin/curl -f http://server:6666/leaps/"
+          "${pkgs.curl.exe} -f http://server:6666/leaps/"
       )
     '';
 })
diff --git a/nixos/tests/magnetico.nix b/nixos/tests/magnetico.nix
index 8433a974f453..327a463522b9 100644
--- a/nixos/tests/magnetico.nix
+++ b/nixos/tests/magnetico.nix
@@ -29,11 +29,11 @@ in
       machine.wait_for_unit("magneticow")
       machine.wait_for_open_port(${toString port})
       machine.succeed(
-          "${pkgs.curl}/bin/curl --fail "
+          "${pkgs.curl.exe} --fail "
           + "-u user:password http://localhost:${toString port}"
       )
       machine.fail(
-          "${pkgs.curl}/bin/curl --fail "
+          "${pkgs.curl.exe} --fail "
           + "-u user:wrongpwd http://localhost:${toString port}"
       )
       machine.shutdown()
diff --git a/nixos/tests/podman/dnsname.nix b/nixos/tests/podman/dnsname.nix
index 3768ae79e067..482ba671977c 100644
--- a/nixos/tests/podman/dnsname.nix
+++ b/nixos/tests/podman/dnsname.nix
@@ -28,7 +28,7 @@ import ../make-test-python.nix (
         podman.succeed("podman ps | grep webserver")
         podman.succeed("""
           for i in `seq 0 120`; do
-            podman run --rm --name=client -v /nix/store:/nix/store -v /run/current-system/sw/bin:/bin scratchimg ${curl}/bin/curl http://webserver:8000 >/dev/console \
+            podman run --rm --name=client -v /nix/store:/nix/store -v /run/current-system/sw/bin:/bin scratchimg ${curl.exe} http://webserver:8000 >/dev/console \
               && exit 0
             sleep 0.5
           done
diff --git a/nixos/tests/prometheus-exporters.nix b/nixos/tests/prometheus-exporters.nix
index 036c037e426c..aeedce3ef6e4 100644
--- a/nixos/tests/prometheus-exporters.nix
+++ b/nixos/tests/prometheus-exporters.nix
@@ -510,14 +510,14 @@ let
         };
         # initialize wallet, creates macaroon needed by exporter
         systemd.services.lnd.postStart = ''
-          ${pkgs.curl}/bin/curl \
+          ${pkgs.curl.exe} \
             --retry 20 \
             --retry-delay 1 \
             --retry-connrefused \
             --cacert /var/lib/lnd/tls.cert \
             -X GET \
             https://localhost:8080/v1/genseed | ${pkgs.jq}/bin/jq -c '.cipher_seed_mnemonic' > /tmp/seed
-          ${pkgs.curl}/bin/curl \
+          ${pkgs.curl.exe} \
             --retry 20 \
             --retry-delay 1 \
             --retry-connrefused \
diff --git a/nixos/tests/searx.nix b/nixos/tests/searx.nix
index 2f808cb65266..b308c375a058 100644
--- a/nixos/tests/searx.nix
+++ b/nixos/tests/searx.nix
@@ -96,7 +96,7 @@ import ./make-test-python.nix ({ pkgs, ...} :
           base.wait_for_open_port(8080)
           base.wait_for_unit("searx")
           base.succeed(
-              "${pkgs.curl}/bin/curl --fail http://localhost:8080"
+              "${pkgs.curl.exe} --fail http://localhost:8080"
           )
           base.shutdown()
 
@@ -105,10 +105,10 @@ import ./make-test-python.nix ({ pkgs, ...} :
           fancy.wait_for_open_port(80)
           fancy.wait_for_unit("uwsgi")
           fancy.succeed(
-              "${pkgs.curl}/bin/curl --fail http://localhost/searx >&2"
+              "${pkgs.curl.exe} --fail http://localhost/searx >&2"
           )
           fancy.succeed(
-              "${pkgs.curl}/bin/curl --fail http://localhost/searx/static/themes/oscar/js/bootstrap.min.js >&2"
+              "${pkgs.curl.exe} --fail http://localhost/searx/static/themes/oscar/js/bootstrap.min.js >&2"
           )
     '';
 })
diff --git a/nixos/tests/shadowsocks/common.nix b/nixos/tests/shadowsocks/common.nix
index 8cbbc3f20684..aa463d7277e4 100644
--- a/nixos/tests/shadowsocks/common.nix
+++ b/nixos/tests/shadowsocks/common.nix
@@ -72,11 +72,11 @@ import ../make-test-python.nix ({ pkgs, lib, ... }: {
       client.wait_for_unit("shadowsocks-client.service")
 
       client.fail(
-          "${pkgs.curl}/bin/curl 192.168.0.1:80"
+          "${pkgs.curl.exe} 192.168.0.1:80"
       )
 
       msg = client.succeed(
-          "${pkgs.curl}/bin/curl --socks5 localhost:1080 192.168.0.1:80"
+          "${pkgs.curl.exe} --socks5 localhost:1080 192.168.0.1:80"
       )
       assert msg == "It works!", "Could not connect through shadowsocks"
     '';
diff --git a/nixos/tests/systemd-journal.nix b/nixos/tests/systemd-journal.nix
index 6ab7c7246318..edec53bd4464 100644
--- a/nixos/tests/systemd-journal.nix
+++ b/nixos/tests/systemd-journal.nix
@@ -16,7 +16,7 @@ import ./make-test-python.nix ({ pkgs, ... }:
     machine.succeed("journalctl --grep=systemd")
 
     machine.succeed(
-        "${pkgs.curl}/bin/curl -s localhost:19531/machine | ${pkgs.jq}/bin/jq -e '.hostname == \"machine\"'"
+        "${pkgs.curl.exe} -s localhost:19531/machine | ${pkgs.jq}/bin/jq -e '.hostname == \"machine\"'"
     )
   '';
 })
diff --git a/pkgs/tools/networking/curl/default.nix b/pkgs/tools/networking/curl/default.nix
index bfd48893165c..7035e351aec7 100644
--- a/pkgs/tools/networking/curl/default.nix
+++ b/pkgs/tools/networking/curl/default.nix
@@ -160,6 +160,7 @@ stdenv.mkDerivation rec {
 
   meta = with lib; {
     description = "A command line tool for transferring files with URL syntax";
+    mainProgram = "curl";
     homepage    = "https://curl.se/";
     license = licenses.curl;
     maintainers = with maintainers; [ lovek323 ];
