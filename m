From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 65/80] restish: allow local networking on darwin
Date: Sun, 13 Dec 2026 19:57:53 +0000
Message-ID: <601985.patch.2efe873f8492@nixpkgs.nixlore.dev>
In-Reply-To: <601985@nixpkgs.nixlore.dev>
References: <601985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601985/commits/2efe873f8492ade169ae14f08bb6fdd124a163fd
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/re/restish/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/re/restish/package.nix b/pkgs/by-name/re/restish/package.nix
index 7855d85d804a..202efb9fda7f 100644
--- a/pkgs/by-name/re/restish/package.nix
+++ b/pkgs/by-name/re/restish/package.nix
@@ -45,6 +45,8 @@ buildGoModule (finalAttrs: {
     "-X=github.com/rest-sh/restish/v2/internal/cli.Version=${finalAttrs.version}"
   ];
 
+  __darwinAllowLocalNetworking = true;
+
   checkFlags = [
     # Tests require network access or use a hard-coded version string
     "-skip=TestAPISyncDiscoveryDoesNotSendAuthToCrossOriginLinkSpec|TestCommandSurfaceHideSupportCommands|TestVersion$|TestVersionCommand"
