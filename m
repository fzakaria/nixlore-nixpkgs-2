From: "Anthony Rabbito" <hello@anthonyrabbito.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] Revert "fix: patch file"
Date: Tue, 19 Apr 2022 12:18:58 +0000
Message-ID: <169317.patch.c839e998967c@nixpkgs.nixlore.dev>
In-Reply-To: <169317@nixpkgs.nixlore.dev>
References: <169317@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169317/commits/c839e998967c4b90951e2902533ae1bc16619b58
X-GitHub-Login: anthr76
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit ca5dbf8d9d0b14715a4ed2aa1032293d67c220e1.
---
 .../check-existence-of-cursor-metadata.patch     | 16 ++++++++++++++++
 1 file changed, 16 insertions(+)

diff --git a/pkgs/applications/networking/browsers/chromium/patches/check-existence-of-cursor-metadata.patch b/pkgs/applications/networking/browsers/chromium/patches/check-existence-of-cursor-metadata.patch
index 2b0ee0a3a8bf..5960db1b68d2 100644
--- a/pkgs/applications/networking/browsers/chromium/patches/check-existence-of-cursor-metadata.patch
+++ b/pkgs/applications/networking/browsers/chromium/patches/check-existence-of-cursor-metadata.patch
@@ -1,3 +1,19 @@
+From c2cd814cdd8cbf8dda6ccec2266327a5321fbde8 Mon Sep 17 00:00:00 2001
+From: Jan Grulich <grulja@gmail.com>
+Date: Tue, 15 Mar 2022 14:31:55 +0100
+Subject: [PATCH] PipeWire capturer: check existence of cursor metadata
+
+Check whether there are any cursor metadata before we try to validate
+and use them, otherwise we might crash on this.
+
+Bug: webrtc:13429
+Change-Id: I365da59a189b6b974cebafc94fec49d5b942efae
+Reviewed-on: https://webrtc-review.googlesource.com/c/src/+/255601
+Reviewed-by: Alexander Cooper <alcooper@chromium.org>
+Commit-Queue: Alexander Cooper <alcooper@chromium.org>
+Cr-Commit-Position: refs/heads/main@{#36240}
+---
+
 diff --git a/modules/desktop_capture/linux/wayland/shared_screencast_stream.cc b/modules/desktop_capture/linux/wayland/shared_screencast_stream.cc
 index a8c86e2..9e81df4 100644
 --- a/modules/desktop_capture/linux/wayland/shared_screencast_stream.cc
