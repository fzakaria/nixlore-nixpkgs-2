From: =?utf-8?q?David_S=C3=A1nchez?= <davidslt+git@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] fix: remove `GOFLAGS` as `-trimpath` is added automatically
Date: Sun, 01 Oct 2023 20:08:24 +0000
Message-ID: <258467.patch.bad8513c916b@nixpkgs.nixlore.dev>
In-Reply-To: <258467@nixpkgs.nixlore.dev>
References: <258467@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258467/commits/bad8513c916b0fc5f264bc862fef10749eb382a4
X-GitHub-Login: DavSanchez
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/opentelemetry-collector-builder/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/op/opentelemetry-collector-builder/package.nix b/pkgs/by-name/op/opentelemetry-collector-builder/package.nix
index 54c9bd8e701c..6a00cd57effd 100644
--- a/pkgs/by-name/op/opentelemetry-collector-builder/package.nix
+++ b/pkgs/by-name/op/opentelemetry-collector-builder/package.nix
@@ -17,7 +17,6 @@ buildGoModule rec {
   sourceRoot = "${src.name}/cmd/builder";
   vendorHash = "sha256-MTwD9xkrq3EudppLSoONgcPCBWlbSmaODLH9NtYgVOk=";
 
-  GOFLAGS = [ "-trimpath" ];
   CGO_ENABLED = 0;
   ldflags = [
     "-s"
