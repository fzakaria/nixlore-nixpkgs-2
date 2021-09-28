From: "Trevor Lee" <trevor@momenti.tv>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] Github Action
Date: Tue, 28 Sep 2021 07:04:18 +0000
Message-ID: <139703.patch.339de3dfca5c@nixpkgs.nixlore.dev>
In-Reply-To: <139703@nixpkgs.nixlore.dev>
References: <139703@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139703/commits/339de3dfca5ce4750a07d52d2d7761a25a758ec5
X-GitHub-Login: jechol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .github/workflows/trevorite-linux.yml | 41 +++++++++++++++++++++++++++
 .github/workflows/trevorite-macos.yml | 41 +++++++++++++++++++++++++++
 2 files changed, 82 insertions(+)
 create mode 100644 .github/workflows/trevorite-linux.yml
 create mode 100644 .github/workflows/trevorite-macos.yml

diff --git a/.github/workflows/trevorite-linux.yml b/.github/workflows/trevorite-linux.yml
new file mode 100644
index 000000000000..87fa56732a43
--- /dev/null
+++ b/.github/workflows/trevorite-linux.yml
@@ -0,0 +1,41 @@
+name: "Linux"
+on:
+  pull_request:
+  push:
+    paths-ignore:
+      - .gitignore
+      - README.md
+      - fetch*
+  schedule:
+    # TIP: Choose a random time here so not all repositories are build at once:
+    # https://www.random.org/clock-times/?num=1&earliest=01%3A00&latest=08%3A00&interval=5&format=html&rnd=new
+    - cron: "25 4 * * *"
+jobs:
+  build:
+    strategy:
+      matrix:
+        cachixName:
+          - jechol
+        nixPath:
+          - nixpkgs=channel:nixpkgs-unstable
+        os: [ubuntu-latest]
+    runs-on: ${{ matrix.os }}
+    steps:
+      - name: Checkout repository
+        uses: actions/checkout@v2.3.4
+      - name: Install nix
+        uses: cachix/install-nix-action@v13
+        with:
+          nix_path: "${{ matrix.nixPath }}"
+      - name: Show nixpkgs version
+        run: nix-instantiate --eval -E '(import <nixpkgs> {}).lib.version'
+      - name: Setup cachix
+        uses: cachix/cachix-action@v10
+        if: ${{ matrix.cachixName != '' }}
+        with:
+          name: ${{ matrix.cachixName }}
+          signingKey: "${{ secrets.CACHIX_AUTH_TOKEN }}"
+      - name: Build nix packages
+        run: nix-build . -A erlang -A elixir
+        env:
+          NIXPKGS_ALLOW_INSECURE: 1
diff --git a/.github/workflows/trevorite-macos.yml b/.github/workflows/trevorite-macos.yml
new file mode 100644
index 000000000000..7df28d2e6e48
--- /dev/null
+++ b/.github/workflows/trevorite-macos.yml
@@ -0,0 +1,41 @@
+name: "macOS"
+on:
+  pull_request:
+  push:
+    paths-ignore:
+      - .gitignore
+      - README.md
+      - fetch*
+  schedule:
+    # TIP: Choose a random time here so not all repositories are build at once:
+    # https://www.random.org/clock-times/?num=1&earliest=01%3A00&latest=08%3A00&interval=5&format=html&rnd=new
+    - cron: "55 2 * * *"
+jobs:
+  build:
+    strategy:
+      matrix:
+        cachixName:
+          - jechol
+        nixPath:
+          - nixpkgs=channel:nixpkgs-unstable
+        os: [macos-latest]
+    runs-on: ${{ matrix.os }}
+    steps:
+      - name: Checkout repository
+        uses: actions/checkout@v2.3.4
+      - name: Install nix
+        uses: cachix/install-nix-action@v13
+        with:
+          nix_path: "${{ matrix.nixPath }}"
+      - name: Show nixpkgs version
+        run: nix-instantiate --eval -E '(import <nixpkgs> {}).lib.version'
+      - name: Setup cachix
+        uses: cachix/cachix-action@v10
+        if: ${{ matrix.cachixName != '' }}
+        with:
+          name: ${{ matrix.cachixName }}
+          signingKey: "${{ secrets.CACHIX_AUTH_TOKEN }}"
+      - name: Build nix packages
+        run: nix-build . -A erlang -A elixir
+        env:
+          NIXPKGS_ALLOW_INSECURE: 1
