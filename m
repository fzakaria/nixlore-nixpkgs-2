From: "Timothy Klim" <git@timothyklim.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nvidia-x11: 455.38 -> 455.45.01
Date: Wed, 28 Apr 2021 04:06:02 +0000
Message-ID: <120972.patch.4a5cab9fe659@nixpkgs.nixlore.dev>
In-Reply-To: <120972@nixpkgs.nixlore.dev>
References: <120972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120972/commits/4a5cab9fe65924ec93f6825cacebaa9f77799b91
X-GitHub-Login: Binary-Eater
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Resolves #114075

(cherry picked from commit a68a0bcc9185303db001ac8336197ac4cf6ad060)

Reason: compiling with linuxPackages_5_10 package fails with nvidia
455.38 driver.

* 455.45 introduced support for kernel 5.9 and 5.10
    * Previous versions will fail to compile due to "get_dma_ops" being
      refactored to a different include in kernel 5.10
        * "get_dma_ops" in kernel 5.9 tree: https://elixir.bootlin.com/linux/v5.9.16/A/ident/get_dma_ops
        * "get_dma_ops" in kernel 5.10 tree: https://elixir.bootlin.com/linux/v5.10/A/ident/get_dma_ops
    * Relevant Gentoo issue: https://bugs.gentoo.org/755722#c2
    * Release Highlights: https://www.nvidia.com/Download/driverResults.aspx/166883/en-us
---
 pkgs/os-specific/linux/nvidia-x11/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/os-specific/linux/nvidia-x11/default.nix b/pkgs/os-specific/linux/nvidia-x11/default.nix
index 96f600d211bb..eed8d6ea30d6 100644
--- a/pkgs/os-specific/linux/nvidia-x11/default.nix
+++ b/pkgs/os-specific/linux/nvidia-x11/default.nix
@@ -22,10 +22,10 @@ rec {
   # Policy: use the highest stable version as the default (on our master).
   stable = if stdenv.hostPlatform.system == "x86_64-linux"
     then generic {
-      version = "455.38";
-      sha256_64bit = "0x6w2kcjm5q9z9l6rkxqabway4qq4h3ynngn36i8ky2dpxc1wzfq";
-      settingsSha256 = "1hk4yvbb7xhfwm8jiwq6fj5m7vg3w7yvgglhfyhq7bbrlklfb4hm";
-      persistencedSha256 = "00mmazv8sy93jvp60v7p954n250f4q3kxc13l4f8fmi28lgv0844";
+      version = "455.45.01";
+      sha256_64bit = "6tyMfggvZVQPp/aiSdgwn7VG/mIGb0lUcnAdyMEDoVM=";
+      settingsSha256 = "70ABqnO/heCp/5IztpU0Lo7eZd4n4wUoTlp1xIQ3aCc=";
+      persistencedSha256 = "36sM+djZvm77Gle7dcZ5tppgzQkD4IA0FJgCGsdZRI8=";
     }
     else legacy_390;
 
