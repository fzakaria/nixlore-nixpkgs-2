From: "figsoda" <figsoda@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] .github/workflows/editorconfig.yml: run editorconfig-checker with `nix shell`
Date: Tue, 28 Feb 2023 18:52:15 +0000
Message-ID: <218853.patch.f4529cd8af0c@nixpkgs.nixlore.dev>
In-Reply-To: <218853@nixpkgs.nixlore.dev>
References: <218853@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218853/commits/f4529cd8af0cafadaaf6cc96315e1631064df86f
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .github/workflows/editorconfig.yml | 11 ++++-------
 1 file changed, 4 insertions(+), 7 deletions(-)

diff --git a/.github/workflows/editorconfig.yml b/.github/workflows/editorconfig.yml
index 549563d4ec26..bffacc0bec8d 100644
--- a/.github/workflows/editorconfig.yml
+++ b/.github/workflows/editorconfig.yml
@@ -29,15 +29,12 @@ jobs:
         # pull_request_target checks out the base branch by default
         ref: refs/pull/${{ github.event.pull_request.number }}/merge
     - uses: cachix/install-nix-action@v19
-      with:
-        # nixpkgs commit is pinned so that it doesn't break
-        # editorconfig-checker 2.4.0
-        nix_path: nixpkgs=https://github.com/NixOS/nixpkgs/archive/c473cc8714710179df205b153f4e9fa007107ff9.tar.gz
-    - name: install editorconfig-checker
-      run: nix-env -iA editorconfig-checker -f '<nixpkgs>'
+      # nixpkgs commit is pinned so that it doesn't break
+      # editorconfig-checker 2.4.0
     - name: Checking EditorConfig
       run: |
-        cat "$HOME/changed_files" | xargs -r editorconfig-checker -disable-indent-size
+        nix shell github:nixos/nixpkgs/c473cc8714710179df205b153f4e9fa007107ff9#editorconfig-checker \
+          -c xargs -r editorconfig-checker -disable-indent-size < "$HOME/changed_files"
     - if: ${{ failure() }}
       run: |
         echo "::error :: Hey! It looks like your changes don't follow our editorconfig settings. Read https://editorconfig.org/#download to configure your editor so you never see this error again."
