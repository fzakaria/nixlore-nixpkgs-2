From: "repparw" <ubritos@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixosTests.docker: keep the container running until docker stop
Date: Sat, 12 Dec 2026 21:30:24 +0000
Message-ID: <601542.patch.38d090b02615@nixpkgs.nixlore.dev>
In-Reply-To: <601542@nixpkgs.nixlore.dev>
References: <601542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601542/commits/38d090b026153842b6f6899428aa63c97fc926da
X-GitHub-Login: repparw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: OpenAI Codex (GPT-6.3-Astra)
---
 nixos/tests/docker.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/tests/docker.nix b/nixos/tests/docker.nix
index 4033ef3bb92e..600cf00372f0 100644
--- a/nixos/tests/docker.nix
+++ b/nixos/tests/docker.nix
@@ -34,7 +34,7 @@
     docker.wait_for_unit("sockets.target")
     docker.succeed("tar cv --files-from /dev/null | docker import - scratchimg")
     docker.succeed(
-        "docker run -d --name=sleeping -v /nix/store:/nix/store -v /run/current-system/sw/bin:/bin scratchimg /bin/sleep 10"
+        "docker run -d --init --name=sleeping -v /nix/store:/nix/store -v /run/current-system/sw/bin:/bin scratchimg /bin/sleep infinity"
     )
     docker.succeed("docker ps | grep sleeping")
     docker.succeed("sudo -u hasprivs docker ps")
