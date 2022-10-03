From: "Someone Serge" <sergei.kozlukov@aalto.fi>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cjdns: hot-fix after python39->python310
Date: Mon, 03 Oct 2022 08:39:01 +0000
Message-ID: <194194.patch.fdc66e98f432@nixpkgs.nixlore.dev>
In-Reply-To: <194194@nixpkgs.nixlore.dev>
References: <194194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194194/commits/fdc66e98f43290690e27a9df2edf6a973485a4ba
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index d58ecb7625b5..414d5afa14a1 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -5125,8 +5125,9 @@ with pkgs;
 
   cilium-cli = callPackage ../applications/networking/cluster/cilium { };
 
-  cjdns = callPackage ../tools/networking/cjdns { };
-  cjdns-tools = callPackage ../tools/admin/cjdns-tools { };
+  # TODO: remove the python3 override
+  # 2022-09-30: cjdns fails to build after the python3=python310 bump
+  cjdns = callPackage ../tools/networking/cjdns { python3 = python39; };
 
   cjson = callPackage ../development/libraries/cjson { };
 
