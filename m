From: "hexchen" <hexchen@lilwit.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] docker: re-allow overriding of docker components
Date: Sun, 25 Sep 2022 13:09:48 +0000
Message-ID: <192887.patch.8e7a3541a4ac@nixpkgs.nixlore.dev>
In-Reply-To: <192887@nixpkgs.nixlore.dev>
References: <192887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192887/commits/8e7a3541a4ac678ce3cb98c4b1ad36a3a120a20f
X-GitHub-Login: hexchen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/virtualization/docker/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/applications/virtualization/docker/default.nix b/pkgs/applications/virtualization/docker/default.nix
index 19c4445a843f..29c8522536a3 100644
--- a/pkgs/applications/virtualization/docker/default.nix
+++ b/pkgs/applications/virtualization/docker/default.nix
@@ -144,6 +144,9 @@ rec {
     pname = "docker";
     inherit version;
 
+    # below inherits allow overriding of docker components
+    inherit moby;
+
     src = fetchFromGitHub {
       owner = "docker";
       repo = "cli";
