From: "hdhog" <hdhog@hdhog.ru>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] added homepage and using buildFlagsArray instead buildPhase
Date: Wed, 21 Apr 2021 18:09:09 +0000
Message-ID: <120097.patch.36775f7b653a@nixpkgs.nixlore.dev>
In-Reply-To: <120097@nixpkgs.nixlore.dev>
References: <120097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120097/commits/36775f7b653a468b100ff232c8a964410f66052a
X-GitHub-Login: hdhog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../git-and-tools/git-chglog/default.nix               | 10 +++-------
 1 file changed, 3 insertions(+), 7 deletions(-)

diff --git a/pkgs/applications/version-management/git-and-tools/git-chglog/default.nix b/pkgs/applications/version-management/git-and-tools/git-chglog/default.nix
index c4cf2395f689..8ec57f2e69e8 100644
--- a/pkgs/applications/version-management/git-and-tools/git-chglog/default.nix
+++ b/pkgs/applications/version-management/git-and-tools/git-chglog/default.nix
@@ -13,17 +13,13 @@ buildGoModule rec {
 
   vendorSha256 = "09zjypmcc3ra7sw81q1pbbrlpxxp4k00p1cfkrrih8wvb25z89h5";
 
-  buildPhase = ''
-    VERSION=${version} make build
-  '';
+  buildFlagsArray = [ "-ldflags= -s -w -X=main.Version=v${version}" ];
 
-  installPhase = ''
-    install -Dm0755 git-chglog $out/bin/git-chglog
-    ./git-chglog --version
-  '';
+  subPackages = [ "cmd/git-chglog" ];
 
   meta = with lib; {
     description = "CHANGELOG generator implemented in Go (Golang)";
+    homepage = "https://github.com/git-chglog/git-chglog";
     license = licenses.mit;
     maintainers = with maintainers; [ ldenefle ];
   };
