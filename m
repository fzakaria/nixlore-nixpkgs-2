From: "figsoda" <figsoda@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] .github/workflows/editorconfig.yml: update editorconfig-checker
Date: Tue, 28 Feb 2023 18:52:16 +0000
Message-ID: <218853.patch.33ddf45feea5@nixpkgs.nixlore.dev>
In-Reply-To: <218853@nixpkgs.nixlore.dev>
References: <218853@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218853/commits/33ddf45feea51c236951c922538e5ee95cfa3c61
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .github/workflows/editorconfig.yml | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/.github/workflows/editorconfig.yml b/.github/workflows/editorconfig.yml
index bffacc0bec8d..8694122ca734 100644
--- a/.github/workflows/editorconfig.yml
+++ b/.github/workflows/editorconfig.yml
@@ -30,10 +30,10 @@ jobs:
         ref: refs/pull/${{ github.event.pull_request.number }}/merge
     - uses: cachix/install-nix-action@v19
       # nixpkgs commit is pinned so that it doesn't break
-      # editorconfig-checker 2.4.0
+      # editorconfig-checker 2.7.0
     - name: Checking EditorConfig
       run: |
-        nix shell github:nixos/nixpkgs/c473cc8714710179df205b153f4e9fa007107ff9#editorconfig-checker \
+        nix shell github:nixos/nixpkgs/3b02c3754fd88f0a9bcf289943159cac244e5745#editorconfig-checker \
           -c xargs -r editorconfig-checker -disable-indent-size < "$HOME/changed_files"
     - if: ${{ failure() }}
       run: |
