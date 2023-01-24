From: "zowoq" <59103226+zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] buildGoModule: set GOPRIVATE for git.sr.ht
Date: Tue, 24 Jan 2023 02:59:02 +0000
Message-ID: <212354.patch.9338fd8efd1e@nixpkgs.nixlore.dev>
In-Reply-To: <212354@nixpkgs.nixlore.dev>
References: <212354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212354/commits/9338fd8efd1e6da3aae70e453d3d5e05bd56aaa9
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> https://sourcehut.org/blog/2023-01-09-gomodulemirror/
> SourceHut will disable git access for the Go Module Mirror on February 24th, 2023.
---
 pkgs/build-support/go/module.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/build-support/go/module.nix b/pkgs/build-support/go/module.nix
index 647f2a2f7adc..0cfa8380be95 100644
--- a/pkgs/build-support/go/module.nix
+++ b/pkgs/build-support/go/module.nix
@@ -98,6 +98,8 @@ let
       runHook preConfigure
       export GOCACHE=$TMPDIR/go-cache
       export GOPATH="$TMPDIR/go"
+      # https://sourcehut.org/blog/2023-01-09-gomodulemirror/
+      export GOPRIVATE=git.sr.ht
       cd "${modRoot}"
       runHook postConfigure
     '';
