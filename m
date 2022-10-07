From: "zowoq" <59103226+zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] .github/workflows/update-terraform-providers.yml: bypass interactive prompt
Date: Fri, 07 Oct 2022 09:40:35 +0000
Message-ID: <194907.patch.98390bef9ef7@nixpkgs.nixlore.dev>
In-Reply-To: <194907@nixpkgs.nixlore.dev>
References: <194907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194907/commits/98390bef9ef739c4cb7393c500e7fd7703ba9f30
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .github/workflows/update-terraform-providers.yml | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/.github/workflows/update-terraform-providers.yml b/.github/workflows/update-terraform-providers.yml
index f996e86376e1..9ea13b676d71 100644
--- a/.github/workflows/update-terraform-providers.yml
+++ b/.github/workflows/update-terraform-providers.yml
@@ -28,7 +28,7 @@ jobs:
         run: |
           git config user.email "41898282+github-actions[bot]@users.noreply.github.com"
           git config user.name "github-actions[bot]"
-          nix-shell \
+          echo | nix-shell \
             maintainers/scripts/update.nix \
             --argstr commit true \
             --argstr keep-going true \
