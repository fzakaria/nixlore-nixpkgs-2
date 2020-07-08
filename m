From: "Mario Rodas" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] golangci-lint: add ldflags
Date: Wed, 08 Jul 2020 06:44:26 +0000
Message-ID: <92688.patch.4568f9bfb1bd@nixpkgs.nixlore.dev>
In-Reply-To: <92688@nixpkgs.nixlore.dev>
References: <92688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92688/commits/4568f9bfb1bdaad9a796fa67e752cc8de6cc1ef7
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/golangci-lint/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/tools/golangci-lint/default.nix b/pkgs/development/tools/golangci-lint/default.nix
index 3b3863a62e73..4f6df136b844 100644
--- a/pkgs/development/tools/golangci-lint/default.nix
+++ b/pkgs/development/tools/golangci-lint/default.nix
@@ -16,6 +16,8 @@ buildGoModule rec {
 
   nativeBuildInputs = [ installShellFiles ];
 
+  buildFlagsArray = [ "-ldflags=-s -w -X main.version=${version} -X main.commit=${src.rev} -X main.date=19700101-00:00:00" ];
+
   postInstall = ''
     for shell in bash zsh; do
       HOME=$TMPDIR $out/bin/golangci-lint completion $shell > golangci-lint.$shell
