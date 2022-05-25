From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] prometheus-dmarc-exporter: pin python at 3.9
Date: Wed, 25 May 2022 23:07:21 +0000
Message-ID: <174629.patch.810cd891b8cf@nixpkgs.nixlore.dev>
In-Reply-To: <174629@nixpkgs.nixlore.dev>
References: <174629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174629/commits/810cd891b8cff178209ccba610aea86d71fbe512
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/monitoring/prometheus/dmarc-exporter/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/servers/monitoring/prometheus/dmarc-exporter/default.nix b/pkgs/servers/monitoring/prometheus/dmarc-exporter/default.nix
index e083df90b413..ff8b0b85814a 100644
--- a/pkgs/servers/monitoring/prometheus/dmarc-exporter/default.nix
+++ b/pkgs/servers/monitoring/prometheus/dmarc-exporter/default.nix
@@ -3,6 +3,7 @@
 let
   inherit (poetry2nix.mkPoetryPackages {
     projectDir = ./.;
+    python = pkgs.python39;
     overrides = [
       poetry2nix.defaultPoetryOverrides
       (import ./poetry-git-overlay.nix { inherit pkgs; })
