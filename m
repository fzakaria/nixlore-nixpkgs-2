From: "zowoq" <59103226+zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] .github/workflows/update-terraform-providers.yml: add nixpkgs-unstable for nix-shell
Date: Wed, 21 Sep 2022 02:14:32 +0000
Message-ID: <192168.patch.4f768d60cebb@nixpkgs.nixlore.dev>
In-Reply-To: <192168@nixpkgs.nixlore.dev>
References: <192168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192168/commits/4f768d60cebbe082035306430eff1638b74c50f8
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

nix_path was removed from the update scripts in 3e63fa279f035df1d3650aa392f3a55a374e4cb4
---
 .github/workflows/update-terraform-providers.yml | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/.github/workflows/update-terraform-providers.yml b/.github/workflows/update-terraform-providers.yml
index 5a7a23f9c789..593ddf14f3ec 100644
--- a/.github/workflows/update-terraform-providers.yml
+++ b/.github/workflows/update-terraform-providers.yml
@@ -18,6 +18,8 @@ jobs:
     steps:
       - uses: actions/checkout@v3
       - uses: cachix/install-nix-action@v17
+        with:
+          nix_path: nixpkgs=channel:nixpkgs-unstable
       - name: setup
         id: setup
         run: |
