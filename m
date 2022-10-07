From: "zowoq" <59103226+zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] .github/workflows/update-terraform-providers.yml: set max-workers to 2
Date: Fri, 07 Oct 2022 12:38:10 +0000
Message-ID: <194926.patch.28f2155b0d3f@nixpkgs.nixlore.dev>
In-Reply-To: <194926@nixpkgs.nixlore.dev>
References: <194926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194926/commits/28f2155b0d3fb74977968a1244e836dd02766d0a
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

also add git clean so logs aren't committed
---
 .github/workflows/update-terraform-providers.yml | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/.github/workflows/update-terraform-providers.yml b/.github/workflows/update-terraform-providers.yml
index 9ea13b676d71..a711ab5db8ff 100644
--- a/.github/workflows/update-terraform-providers.yml
+++ b/.github/workflows/update-terraform-providers.yml
@@ -32,7 +32,9 @@ jobs:
             maintainers/scripts/update.nix \
             --argstr commit true \
             --argstr keep-going true \
+            --argstr max-workers 2 \
             --argstr path terraform-providers
+          git clean -f
       - name: create PR
         uses: peter-evans/create-pull-request@v4
         with:
