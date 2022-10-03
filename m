From: "David McFarland" <corngood@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/10] github-runner: use fake HOME in dependency fetcher
Date: Mon, 03 Oct 2022 19:33:47 +0000
Message-ID: <194276.patch.858da95dc011@nixpkgs.nixlore.dev>
In-Reply-To: <194276@nixpkgs.nixlore.dev>
References: <194276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194276/commits/858da95dc011544f2901c9bfc965dad8c979cb4a
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../tools/continuous-integration/github-runner/default.nix       | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/tools/continuous-integration/github-runner/default.nix b/pkgs/development/tools/continuous-integration/github-runner/default.nix
index 351b8e5e4d47..ba03da0a8520 100644
--- a/pkgs/development/tools/continuous-integration/github-runner/default.nix
+++ b/pkgs/development/tools/continuous-integration/github-runner/default.nix
@@ -333,6 +333,7 @@ stdenv.mkDerivation rec {
 
       printf "\n* Setup workdir\n"
       workdir="$(mktemp -d /tmp/${pname}.XXX)"
+      HOME="$workdir"/.fake-home
       cp -rT "${src}" "$workdir"
       chmod -R +w "$workdir"
       trap 'rm -rf "$workdir"' EXIT
