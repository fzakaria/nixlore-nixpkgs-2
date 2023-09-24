From: "Niels Mentink" <niels@ment.ink>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lunarvim: init at 1.3.0
Date: Sun, 24 Sep 2023 09:58:27 +0000
Message-ID: <257063.patch.266e0f99a483@nixpkgs.nixlore.dev>
In-Reply-To: <257063@nixpkgs.nixlore.dev>
References: <257063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257063/commits/266e0f99a483d8e699f32b050c55981fd950de70
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: natsukium <tomoya.otabi@gmail.com>
Co-authored-by: Marc Jakobi <marc@jakobi.dev>
---
 pkgs/by-name/lu/lunarvim/package.nix | 97 ++++++++++++++++++++++++++++
 1 file changed, 97 insertions(+)
 create mode 100644 pkgs/by-name/lu/lunarvim/package.nix

diff --git a/pkgs/by-name/lu/lunarvim/package.nix b/pkgs/by-name/lu/lunarvim/package.nix
new file mode 100644
index 000000000000..094be3ac09ba
--- /dev/null
+++ b/pkgs/by-name/lu/lunarvim/package.nix
@@ -0,0 +1,97 @@
+{ fd
+, fetchFromGitHub
+, fzf
+, git
+, lib
+, makeWrapper
+, neovim
+, nodePackages
+, python3
+, ripgrep
+, stdenv
+, tree-sitter
+}:
+let
+  lunar-python = python3.withPackages ( p: with p; [ pynvim ] );
+  runtimeDeps = [
+    fd
+    fzf
+    git
+    neovim
+    ripgrep
+    lunar-python
+    tree-sitter
+    nodePackages.neovim
+  ];
+in
+stdenv.mkDerivation (finalAttrs: {
+  pname = "lunarvim";
+  version = "1.3.0";
+
+  src = fetchFromGitHub {
+    owner = "LunarVim";
+    repo = "LunarVim";
+    rev = "refs/tags/${finalAttrs.version}";
+    hash = "sha256-z1Cw3wGpFDmlrAIy7rrjlMtzcW7a6HWSjI+asEDcGPA=";
+  };
+
+  nativeBuildInputs = [ makeWrapper ];
+
+  dontBuild = true;
+
+  installPhase = ''
+    runHook preInstall
+    mkdir $out
+
+
+    # Install required files
+    export LUNARVIM_BASE_DIR="$out/base"
+    mkdir $LUNARVIM_BASE_DIR
+    cp init.lua $LUNARVIM_BASE_DIR
+    cp -r {lua,snapshots} $LUNARVIM_BASE_DIR
+
+    # Create laucher script
+
+    ## Copy template to where the installer script expects it
+    install -D ./utils/bin/lvim.template -t $LUNARVIM_BASE_DIR/utils/bin
+
+    ## Required by the installer - will replace values in the template
+    export INSTALL_PREFIX="$out"
+    export XDG_DATA_HOME='"$HOME/.local/share"'
+    export XDG_CACHE_HOME='"$HOME/.cache"'
+    export XDG_CONFIG_HOME='"$HOME/.config"'
+
+    bash ./utils/installer/install_bin.sh
+    wrapProgram "$out/bin/lvim" \
+      --prefix PATH : ${lib.makeBinPath runtimeDeps }
+
+    ## Remove the template after installation
+    rm -rf $LUNARVIM_BASE_DIR/utils
+
+    # Copy desktop icons
+    ## They have to be in share/icons/WIDTHxHEIGHT/app/lvim.svg
+    for formatFolder in utils/desktop/* ; do
+      if ! [[ -d "$formatFolder" ]] ; then
+        continue
+      fi
+      format=$(basename "$formatFolder")
+      targetFormatFolder="$out/share/icons/hicolor/$format/apps"
+      install -Dm444 "$formatFolder"/* -t "$targetFormatFolder"
+    done
+
+    # Create desktop launcher
+    install -Dm444 utils/desktop/*.desktop -t $out/share/applications/
+
+    runHook postInstall
+  '';
+
+  meta = with lib; {
+    description = "An IDE layer for Neovim with sane defaults";
+    homepage = "https://www.lunarvim.org/";
+    changelog = "https://github.com/LunarVim/LunarVim/blob/${finalAttrs.src.rev}/CHANGELOG.md";
+    license = licenses.gpl3Only;
+    maintainers = with lib.maintainers; [ loveisgrief ];
+    platforms = platforms.unix;
+    mainProgram = "lvim";
+  };
+})
