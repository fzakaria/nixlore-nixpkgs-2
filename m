From: =?utf-8?q?Na=C3=AFm_Favier?= <n@monade.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/make-options-doc: use dummy store for XML conversion
Date: Thu, 19 Jan 2023 20:48:19 +0000
Message-ID: <211648.patch.77190ac3adbe@nixpkgs.nixlore.dev>
In-Reply-To: <211648@nixpkgs.nixlore.dev>
References: <211648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211648/commits/77190ac3adbe45aea2b5dbdc9adc6f1d58144c2d
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Mirror of https://gitlab.com/rycee/nmd/-/merge_requests/10

`dummy://` was added in Nix 2.4, but since we use `pkgs.nix` directly
this is not an issue. https://nixos.org/manual/nix/unstable/release-notes/rl-2.4.html
---
 nixos/lib/make-options-doc/default.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/nixos/lib/make-options-doc/default.nix b/nixos/lib/make-options-doc/default.nix
index e2ed7bb71885..a5162ae0cc32 100644
--- a/nixos/lib/make-options-doc/default.nix
+++ b/nixos/lib/make-options-doc/default.nix
@@ -157,9 +157,8 @@ in rec {
   # The actual generation of the xml file is done in nix purely for the convenience
   # of not having to generate the xml some other way
   optionsXML = pkgs.runCommand "options.xml" {} ''
-    export NIX_STORE_DIR=$TMPDIR/store
-    export NIX_STATE_DIR=$TMPDIR/state
     ${pkgs.nix}/bin/nix-instantiate \
+      --store dummy:// \
       --eval --xml --strict ${./optionsJSONtoXML.nix} \
       --argstr file ${optionsJSON}/share/doc/nixos/options.json \
       > "$out"
