From: "Mathieu Fenniak" <mathieu@fenniak.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] prometheus-podman-exporter: code review updates
Date: Mon, 07 Nov 2022 21:23:44 +0000
Message-ID: <200087.patch.955770c86af8@nixpkgs.nixlore.dev>
In-Reply-To: <200087@nixpkgs.nixlore.dev>
References: <200087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200087/commits/955770c86af8dbb0347c71b791c831569b185416
X-GitHub-Login: mfenniak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/monitoring/prometheus/podman-exporter.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/servers/monitoring/prometheus/podman-exporter.nix b/pkgs/servers/monitoring/prometheus/podman-exporter.nix
index d357fc22d9a5..bfac318e6eab 100644
--- a/pkgs/servers/monitoring/prometheus/podman-exporter.nix
+++ b/pkgs/servers/monitoring/prometheus/podman-exporter.nix
@@ -27,17 +27,17 @@ buildGoModule rec {
   vendorSha256 = null;
 
   nativeBuildInputs = [ makeWrapper pkg-config ];
-  buildInputs = [ btrfs-progs gpgme lvm2.dev ];
+  buildInputs = [ btrfs-progs gpgme lvm2 ];
 
   doCheck = true;
 
   postInstall = ''
-    wrapProgram $out/bin/${pname} \
+    wrapProgram $out/bin/prometheus-podman-exporter \
       --prefix PATH : ${lib.makeBinPath [ runc crun conmon ]}
   '';
 
   meta = with lib; {
-    inherit (src.meta) homepage;
+    homepage = "https://github.com/containers/prometheus-podman-exporter";
     description = "A Prometheus exporter for podman environments";
     license = licenses.asl20;
     maintainers = with maintainers; [ mfenniak ];
