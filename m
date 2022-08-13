From: "Federico Beffa" <beffa@fbengineering.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gnome.mutter: Fix stride calculation when using dmabufs
Date: Sat, 13 Aug 2022 12:20:46 +0000
Message-ID: <186435.patch.fef487f95cf9@nixpkgs.nixlore.dev>
In-Reply-To: <186435@nixpkgs.nixlore.dev>
References: <186435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186435/commits/fef487f95cf9415bf74f47a81e974ada5f83e824
X-GitHub-Login: fedeinthemix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sharing screen with applications using DMA-BUF at some screen
resolutions results in a corrupted image.  The added patch
'fix-stream-stride-2513.patch' fixes the problem by correcting the
stride calculation. The patch has been merged into the main repository
and should be included in GNOME 43.0, see
https://gitlab.gnome.org/GNOME/mutter/-/merge_requests/2513.
---
 pkgs/desktops/gnome/core/mutter/default.nix   |  4 ++
 .../core/mutter/fix-stream-stride-2513.patch  | 46 +++++++++++++++++++
 2 files changed, 50 insertions(+)
 create mode 100644 pkgs/desktops/gnome/core/mutter/fix-stream-stride-2513.patch

diff --git a/pkgs/desktops/gnome/core/mutter/default.nix b/pkgs/desktops/gnome/core/mutter/default.nix
index 21488f23daa3..0662d1599c2b 100644
--- a/pkgs/desktops/gnome/core/mutter/default.nix
+++ b/pkgs/desktops/gnome/core/mutter/default.nix
@@ -64,6 +64,10 @@ let self = stdenv.mkDerivation rec {
       src = ./fix-paths.patch;
       inherit zenity;
     })
+
+    # Fix stride calculation, see https://gitlab.gnome.org/GNOME/mutter/-/merge_requests/2513
+    # The patch was merged into the main mutter repository and should be included from GNOME 43.0.
+    ./fix-stream-stride-2513.patch
   ];
 
   mesonFlags = [
diff --git a/pkgs/desktops/gnome/core/mutter/fix-stream-stride-2513.patch b/pkgs/desktops/gnome/core/mutter/fix-stream-stride-2513.patch
new file mode 100644
index 000000000000..61b2f0069dc2
--- /dev/null
+++ b/pkgs/desktops/gnome/core/mutter/fix-stream-stride-2513.patch
@@ -0,0 +1,46 @@
+diff --git a/src/backends/meta-screen-cast-stream-src.c b/src/backends/meta-screen-cast-stream-src.c
+index 0d8bc175142f5da2b350ed5a6d81c2773f3ed832..806fa806c1e005b0f1f52f75376a8c7a79e7da9a 100644
+--- a/src/backends/meta-screen-cast-stream-src.c
++++ b/src/backends/meta-screen-cast-stream-src.c
+@@ -569,6 +569,26 @@ maybe_schedule_follow_up_frame (MetaScreenCastStreamSrc *src,
+                                                    src);
+ }
+ 
++static int32_t
++meta_screen_cast_stream_src_calculate_stride (MetaScreenCastStreamSrc *src,
++                                              struct spa_data         *spa_data)
++{
++  MetaScreenCastStreamSrcPrivate *priv =
++    meta_screen_cast_stream_src_get_instance_private (src);
++  CoglDmaBufHandle *dmabuf_handle = NULL;
++
++  if (spa_data->type == SPA_DATA_DmaBuf)
++    {
++      dmabuf_handle = g_hash_table_lookup (priv->dmabuf_handles,
++                                           GINT_TO_POINTER (spa_data->fd));
++    }
++
++  if (dmabuf_handle)
++    return cogl_dma_buf_handle_get_stride (dmabuf_handle);
++  else
++    return priv->video_stride;
++}
++
+ void
+ meta_screen_cast_stream_src_maybe_record_frame (MetaScreenCastStreamSrc  *src,
+                                                 MetaScreenCastRecordFlag  flags)
+@@ -631,10 +651,12 @@ meta_screen_cast_stream_src_maybe_record_frame (MetaScreenCastStreamSrc  *src,
+       g_clear_handle_id (&priv->follow_up_frame_source_id, g_source_remove);
+       if (do_record_frame (src, flags, spa_buffer, data, &error))
+         {
++          struct spa_data *spa_data = &spa_buffer->datas[0];
+           struct spa_meta_region *spa_meta_video_crop;
+ 
+-          spa_buffer->datas[0].chunk->size = spa_buffer->datas[0].maxsize;
+-          spa_buffer->datas[0].chunk->stride = priv->video_stride;
++          spa_data->chunk->size = spa_data->maxsize;
++          spa_data->chunk->stride =
++            meta_screen_cast_stream_src_calculate_stride (src, spa_data);
+ 
+           /* Update VideoCrop if needed */
+           spa_meta_video_crop =
