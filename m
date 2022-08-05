From: "Astro" <astro@spaceboyz.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] wargus: fixup path in .desktop file
Date: Fri, 05 Aug 2022 22:43:25 +0000
Message-ID: <185319.patch.0001033c2924@nixpkgs.nixlore.dev>
In-Reply-To: <185319@nixpkgs.nixlore.dev>
References: <185319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185319/commits/0001033c2924f2458ac83a022a81718caef3afe0
X-GitHub-Login: astro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/wargus/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/games/wargus/default.nix b/pkgs/games/wargus/default.nix
index 9cae3c537840..ca4b70923eca 100644
--- a/pkgs/games/wargus/default.nix
+++ b/pkgs/games/wargus/default.nix
@@ -46,6 +46,8 @@ stdenv.mkDerivation rec {
   postInstall = ''
     makeWrapper $out/games/wargus $out/bin/wargus \
       --prefix PATH : ${lib.makeBinPath [ "$out" ]}
+    substituteInPlace $out/share/applications/wargus.desktop \
+      --replace $out/games/wargus $out/bin/wargus
 
     $out/bin/wartool -v -r ${data} $out/share/games/stratagus/wargus
     ln -s $out/share/games/stratagus/wargus/{contrib/black_title.png,graphics/ui/black_title.png}
