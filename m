From: "zowoq" <59103226+zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] containerd: remove broken manual
Date: Wed, 16 Feb 2022 06:19:48 +0000
Message-ID: <160268.patch.a2065fe81924@nixpkgs.nixlore.dev>
In-Reply-To: <160268@nixpkgs.nixlore.dev>
References: <160268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160268/commits/a2065fe81924d9d241c1376573fcc86731503953
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`make man` build dependencies aren't included in the vendor directory
---
 pkgs/applications/virtualization/containerd/default.nix | 5 +----
 1 file changed, 1 insertion(+), 4 deletions(-)

diff --git a/pkgs/applications/virtualization/containerd/default.nix b/pkgs/applications/virtualization/containerd/default.nix
index 450397c9282a..f646eef5d23f 100644
--- a/pkgs/applications/virtualization/containerd/default.nix
+++ b/pkgs/applications/virtualization/containerd/default.nix
@@ -12,8 +12,6 @@ buildGoModule rec {
   pname = "containerd";
   version = "1.6.0";
 
-  outputs = [ "out" "man" ];
-
   src = fetchFromGitHub {
     owner = "containerd";
     repo = "containerd";
@@ -32,14 +30,13 @@ buildGoModule rec {
   buildPhase = ''
     runHook preBuild
     patchShebangs .
-    make binaries man "VERSION=v${version}" "REVISION=${src.rev}"
+    make binaries "VERSION=v${version}" "REVISION=${src.rev}"
     runHook postBuild
   '';
 
   installPhase = ''
     runHook preInstall
     install -Dm555 bin/* -t $out/bin
-    installManPage man/*.[1-9]
     installShellCompletion --bash contrib/autocomplete/ctr
     installShellCompletion --zsh --name _ctr contrib/autocomplete/zsh_autocomplete
     runHook postInstall
