From: "Connor Baker" <connor.baker@tweag.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/7] cudaPackages: regen & move manifests to cuda-modules
Date: Wed, 20 Sep 2023 16:11:36 +0000
Message-ID: <256324.patch.4a25023c2ef6@nixpkgs.nixlore.dev>
In-Reply-To: <256324@nixpkgs.nixlore.dev>
References: <256324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256324/commits/4a25023c2ef6f05904d27867aab8e71c034198a9
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../redist/manifests/redistrib_11.4.4.json    |  862 -------
 .../redist/manifests/redistrib_11.5.2.json    |  873 -------
 .../redist/manifests/redistrib_11.6.2.json    |  873 -------
 .../redist/manifests/redistrib_11.7.0.json    |  879 -------
 .../redist/manifests/redistrib_11.8.0.json    | 1074 ---------
 .../redist/manifests/redistrib_12.0.1.json    | 1128 ---------
 .../redist/manifests/redistrib_12.1.1.json    | 1127 ---------
 .../redist/manifests/redistrib_12.2.0.json    | 1151 ---------
 .../manifests/redistrib_features_11.4.4.json  | 1518 ------------
 .../manifests/redistrib_features_11.5.2.json  | 1536 ------------
 .../manifests/redistrib_features_11.6.2.json  | 1546 -------------
 .../manifests/redistrib_features_11.7.0.json  | 1565 -------------
 .../manifests/redistrib_features_11.8.0.json  | 1938 ----------------
 .../manifests/redistrib_features_12.0.1.json  | 2050 -----------------
 .../manifests/redistrib_features_12.1.1.json  | 2050 -----------------
 .../manifests/redistrib_features_12.2.0.json  | 2030 ----------------
 .../cuda/manifests/feature_11.4.4.json        | 1212 ++++++++++
 .../cuda/manifests/feature_11.5.2.json        | 1224 ++++++++++
 .../cuda/manifests/feature_11.6.2.json        | 1224 ++++++++++
 .../cuda/manifests/feature_11.7.1.json        | 1244 ++++++++++
 .../cuda/manifests/feature_11.8.0.json        | 1540 +++++++++++++
 .../cuda/manifests/feature_12.0.1.json        | 1622 +++++++++++++
 .../cuda/manifests/feature_12.1.1.json        | 1622 +++++++++++++
 .../cuda/manifests/feature_12.2.2.json        | 1600 +++++++++++++
 .../cuda/manifests/redistrib_11.4.4.json      |  862 +++++++
 .../cuda/manifests/redistrib_11.5.2.json      |  873 +++++++
 .../cuda/manifests/redistrib_11.6.2.json      |  873 +++++++
 .../cuda/manifests/redistrib_11.7.1.json      |  885 +++++++
 .../cuda/manifests/redistrib_11.8.0.json      | 1074 +++++++++
 .../cuda/manifests/redistrib_12.0.1.json      | 1127 +++++++++
 .../cuda/manifests/redistrib_12.1.1.json      | 1127 +++++++++
 .../cuda/manifests/redistrib_12.2.2.json      | 1151 +++++++++
 .../cutensor/manifests/feature_1.3.3.json     |   44 +
 .../cutensor/manifests/feature_1.4.0.json     |   44 +
 .../cutensor/manifests/feature_1.5.0.json     |   44 +
 .../cutensor/manifests/feature_1.6.2.json     |   44 +
 .../cutensor/manifests/feature_1.7.0.json     |   44 +
 .../cutensor/manifests/redistrib_1.3.3.json   |   32 +
 .../cutensor/manifests/redistrib_1.4.0.json   |   32 +
 .../cutensor/manifests/redistrib_1.5.0.json   |   32 +
 .../cutensor/manifests/redistrib_1.6.2.json   |   32 +
 .../cutensor/manifests/redistrib_1.7.0.json   |   32 +
 42 files changed, 19640 insertions(+), 22200 deletions(-)
 delete mode 100644 pkgs/development/compilers/cudatoolkit/redist/manifests/redistrib_11.4.4.json
 delete mode 100644 pkgs/development/compilers/cudatoolkit/redist/manifests/redistrib_11.5.2.json
 delete mode 100644 pkgs/development/compilers/cudatoolkit/redist/manifests/redistrib_11.6.2.json
 delete mode 100644 pkgs/development/compilers/cudatoolkit/redist/manifests/redistrib_11.7.0.json
 delete mode 100644 pkgs/development/compilers/cudatoolkit/redist/manifests/redistrib_11.8.0.json
 delete mode 100644 pkgs/development/compilers/cudatoolkit/redist/manifests/redistrib_12.0.1.json
 delete mode 100644 pkgs/development/compilers/cudatoolkit/redist/manifests/redistrib_12.1.1.json
 delete mode 100644 pkgs/development/compilers/cudatoolkit/redist/manifests/redistrib_12.2.0.json
 delete mode 100644 pkgs/development/compilers/cudatoolkit/redist/manifests/redistrib_features_11.4.4.json
 delete mode 100644 pkgs/development/compilers/cudatoolkit/redist/manifests/redistrib_features_11.5.2.json
 delete mode 100644 pkgs/development/compilers/cudatoolkit/redist/manifests/redistrib_features_11.6.2.json
 delete mode 100644 pkgs/development/compilers/cudatoolkit/redist/manifests/redistrib_features_11.7.0.json
 delete mode 100644 pkgs/development/compilers/cudatoolkit/redist/manifests/redistrib_features_11.8.0.json
 delete mode 100644 pkgs/development/compilers/cudatoolkit/redist/manifests/redistrib_features_12.0.1.json
 delete mode 100644 pkgs/development/compilers/cudatoolkit/redist/manifests/redistrib_features_12.1.1.json
 delete mode 100644 pkgs/development/compilers/cudatoolkit/redist/manifests/redistrib_features_12.2.0.json
 create mode 100644 pkgs/development/cuda-modules/cuda/manifests/feature_11.4.4.json
 create mode 100644 pkgs/development/cuda-modules/cuda/manifests/feature_11.5.2.json
 create mode 100644 pkgs/development/cuda-modules/cuda/manifests/feature_11.6.2.json
 create mode 100644 pkgs/development/cuda-modules/cuda/manifests/feature_11.7.1.json
 create mode 100644 pkgs/development/cuda-modules/cuda/manifests/feature_11.8.0.json
 create mode 100644 pkgs/development/cuda-modules/cuda/manifests/feature_12.0.1.json
 create mode 100644 pkgs/development/cuda-modules/cuda/manifests/feature_12.1.1.json
 create mode 100644 pkgs/development/cuda-modules/cuda/manifests/feature_12.2.2.json
 create mode 100644 pkgs/development/cuda-modules/cuda/manifests/redistrib_11.4.4.json
 create mode 100644 pkgs/development/cuda-modules/cuda/manifests/redistrib_11.5.2.json
 create mode 100644 pkgs/development/cuda-modules/cuda/manifests/redistrib_11.6.2.json
 create mode 100644 pkgs/development/cuda-modules/cuda/manifests/redistrib_11.7.1.json
 create mode 100644 pkgs/development/cuda-modules/cuda/manifests/redistrib_11.8.0.json
 create mode 100644 pkgs/development/cuda-modules/cuda/manifests/redistrib_12.0.1.json
 create mode 100644 pkgs/development/cuda-modules/cuda/manifests/redistrib_12.1.1.json
 create mode 100644 pkgs/development/cuda-modules/cuda/manifests/redistrib_12.2.2.json
 create mode 100644 pkgs/development/cuda-modules/cutensor/manifests/feature_1.3.3.json
 create mode 100644 pkgs/development/cuda-modules/cutensor/manifests/feature_1.4.0.json
 create mode 100644 pkgs/development/cuda-modules/cutensor/manifests/feature_1.5.0.json
 create mode 100644 pkgs/development/cuda-modules/cutensor/manifests/feature_1.6.2.json
 create mode 100644 pkgs/development/cuda-modules/cutensor/manifests/feature_1.7.0.json
 create mode 100644 pkgs/development/cuda-modules/cutensor/manifests/redistrib_1.3.3.json
 create mode 100644 pkgs/development/cuda-modules/cutensor/manifests/redistrib_1.4.0.json
 create mode 100644 pkgs/development/cuda-modules/cutensor/manifests/redistrib_1.5.0.json
 create mode 100644 pkgs/development/cuda-modules/cutensor/manifests/redistrib_1.6.2.json
 create mode 100644 pkgs/development/cuda-modules/cutensor/manifests/redistrib_1.7.0.json

[nixlore: this patch is 1321919 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/development/compilers/cudatoolkit/redist/manifests/redistrib_11.4.4.json b/pkgs/development/compilers/cudatoolkit/redist/manifests/redistrib_11.4.4.json
diff --git a/pkgs/development/compilers/cudatoolkit/redist/manifests/redistrib_11.5.2.json b/pkgs/development/compilers/cudatoolkit/redist/manifests/redistrib_11.5.2.json
diff --git a/pkgs/development/compilers/cudatoolkit/redist/manifests/redistrib_11.6.2.json b/pkgs/development/compilers/cudatoolkit/redist/manifests/redistrib_11.6.2.json
diff --git a/pkgs/development/compilers/cudatoolkit/redist/manifests/redistrib_11.7.0.json b/pkgs/development/compilers/cudatoolkit/redist/manifests/redistrib_11.7.0.json
diff --git a/pkgs/development/compilers/cudatoolkit/redist/manifests/redistrib_11.8.0.json b/pkgs/development/compilers/cudatoolkit/redist/manifests/redistrib_11.8.0.json
diff --git a/pkgs/development/compilers/cudatoolkit/redist/manifests/redistrib_12.0.1.json b/pkgs/development/compilers/cudatoolkit/redist/manifests/redistrib_12.0.1.json
diff --git a/pkgs/development/compilers/cudatoolkit/redist/manifests/redistrib_12.1.1.json b/pkgs/development/compilers/cudatoolkit/redist/manifests/redistrib_12.1.1.json
diff --git a/pkgs/development/compilers/cudatoolkit/redist/manifests/redistrib_12.2.0.json b/pkgs/development/compilers/cudatoolkit/redist/manifests/redistrib_12.2.0.json
diff --git a/pkgs/development/compilers/cudatoolkit/redist/manifests/redistrib_features_11.4.4.json b/pkgs/development/compilers/cudatoolkit/redist/manifests/redistrib_features_11.4.4.json
diff --git a/pkgs/development/compilers/cudatoolkit/redist/manifests/redistrib_features_11.5.2.json b/pkgs/development/compilers/cudatoolkit/redist/manifests/redistrib_features_11.5.2.json
diff --git a/pkgs/development/compilers/cudatoolkit/redist/manifests/redistrib_features_11.6.2.json b/pkgs/development/compilers/cudatoolkit/redist/manifests/redistrib_features_11.6.2.json
diff --git a/pkgs/development/compilers/cudatoolkit/redist/manifests/redistrib_features_11.7.0.json b/pkgs/development/compilers/cudatoolkit/redist/manifests/redistrib_features_11.7.0.json
diff --git a/pkgs/development/compilers/cudatoolkit/redist/manifests/redistrib_features_11.8.0.json b/pkgs/development/compilers/cudatoolkit/redist/manifests/redistrib_features_11.8.0.json
diff --git a/pkgs/development/compilers/cudatoolkit/redist/manifests/redistrib_features_12.0.1.json b/pkgs/development/compilers/cudatoolkit/redist/manifests/redistrib_features_12.0.1.json
diff --git a/pkgs/development/compilers/cudatoolkit/redist/manifests/redistrib_features_12.1.1.json b/pkgs/development/compilers/cudatoolkit/redist/manifests/redistrib_features_12.1.1.json
diff --git a/pkgs/development/compilers/cudatoolkit/redist/manifests/redistrib_features_12.2.0.json b/pkgs/development/compilers/cudatoolkit/redist/manifests/redistrib_features_12.2.0.json
diff --git a/pkgs/development/cuda-modules/cuda/manifests/feature_11.4.4.json b/pkgs/development/cuda-modules/cuda/manifests/feature_11.4.4.json
diff --git a/pkgs/development/cuda-modules/cuda/manifests/feature_11.5.2.json b/pkgs/development/cuda-modules/cuda/manifests/feature_11.5.2.json
diff --git a/pkgs/development/cuda-modules/cuda/manifests/feature_11.6.2.json b/pkgs/development/cuda-modules/cuda/manifests/feature_11.6.2.json
diff --git a/pkgs/development/cuda-modules/cuda/manifests/feature_11.7.1.json b/pkgs/development/cuda-modules/cuda/manifests/feature_11.7.1.json
diff --git a/pkgs/development/cuda-modules/cuda/manifests/feature_11.8.0.json b/pkgs/development/cuda-modules/cuda/manifests/feature_11.8.0.json
diff --git a/pkgs/development/cuda-modules/cuda/manifests/feature_12.0.1.json b/pkgs/development/cuda-modules/cuda/manifests/feature_12.0.1.json
diff --git a/pkgs/development/cuda-modules/cuda/manifests/feature_12.1.1.json b/pkgs/development/cuda-modules/cuda/manifests/feature_12.1.1.json
diff --git a/pkgs/development/cuda-modules/cuda/manifests/feature_12.2.2.json b/pkgs/development/cuda-modules/cuda/manifests/feature_12.2.2.json
diff --git a/pkgs/development/cuda-modules/cuda/manifests/redistrib_11.4.4.json b/pkgs/development/cuda-modules/cuda/manifests/redistrib_11.4.4.json
diff --git a/pkgs/development/cuda-modules/cuda/manifests/redistrib_11.5.2.json b/pkgs/development/cuda-modules/cuda/manifests/redistrib_11.5.2.json
diff --git a/pkgs/development/cuda-modules/cuda/manifests/redistrib_11.6.2.json b/pkgs/development/cuda-modules/cuda/manifests/redistrib_11.6.2.json
diff --git a/pkgs/development/cuda-modules/cuda/manifests/redistrib_11.7.1.json b/pkgs/development/cuda-modules/cuda/manifests/redistrib_11.7.1.json
diff --git a/pkgs/development/cuda-modules/cuda/manifests/redistrib_11.8.0.json b/pkgs/development/cuda-modules/cuda/manifests/redistrib_11.8.0.json
diff --git a/pkgs/development/cuda-modules/cuda/manifests/redistrib_12.0.1.json b/pkgs/development/cuda-modules/cuda/manifests/redistrib_12.0.1.json
diff --git a/pkgs/development/cuda-modules/cuda/manifests/redistrib_12.1.1.json b/pkgs/development/cuda-modules/cuda/manifests/redistrib_12.1.1.json
diff --git a/pkgs/development/cuda-modules/cuda/manifests/redistrib_12.2.2.json b/pkgs/development/cuda-modules/cuda/manifests/redistrib_12.2.2.json
diff --git a/pkgs/development/cuda-modules/cutensor/manifests/feature_1.3.3.json b/pkgs/development/cuda-modules/cutensor/manifests/feature_1.3.3.json
diff --git a/pkgs/development/cuda-modules/cutensor/manifests/feature_1.4.0.json b/pkgs/development/cuda-modules/cutensor/manifests/feature_1.4.0.json
diff --git a/pkgs/development/cuda-modules/cutensor/manifests/feature_1.5.0.json b/pkgs/development/cuda-modules/cutensor/manifests/feature_1.5.0.json
diff --git a/pkgs/development/cuda-modules/cutensor/manifests/feature_1.6.2.json b/pkgs/development/cuda-modules/cutensor/manifests/feature_1.6.2.json
diff --git a/pkgs/development/cuda-modules/cutensor/manifests/feature_1.7.0.json b/pkgs/development/cuda-modules/cutensor/manifests/feature_1.7.0.json
diff --git a/pkgs/development/cuda-modules/cutensor/manifests/redistrib_1.3.3.json b/pkgs/development/cuda-modules/cutensor/manifests/redistrib_1.3.3.json
diff --git a/pkgs/development/cuda-modules/cutensor/manifests/redistrib_1.4.0.json b/pkgs/development/cuda-modules/cutensor/manifests/redistrib_1.4.0.json
diff --git a/pkgs/development/cuda-modules/cutensor/manifests/redistrib_1.5.0.json b/pkgs/development/cuda-modules/cutensor/manifests/redistrib_1.5.0.json
diff --git a/pkgs/development/cuda-modules/cutensor/manifests/redistrib_1.6.2.json b/pkgs/development/cuda-modules/cutensor/manifests/redistrib_1.6.2.json
diff --git a/pkgs/development/cuda-modules/cutensor/manifests/redistrib_1.7.0.json b/pkgs/development/cuda-modules/cutensor/manifests/redistrib_1.7.0.json

The whole patch: https://github.com/NixOS/nixpkgs/commit/4a25023c2ef6f05904d27867aab8e71c034198a9.patch
