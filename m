From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mplayer: fix build failure with ffmpeg 4.4
Date: Sat, 15 May 2021 07:10:06 +0000
Message-ID: <123068.rc632908122@nixpkgs.nixlore.dev>
In-Reply-To: <123068@nixpkgs.nixlore.dev>
References: <123068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123068#discussion_r632908122
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/mplayer/svn-r38188-ffmpeg44fix.patch b/pkgs/applications/video/mplayer/svn-r38188-ffmpeg44fix.patch
> @@ -0,0 +1,22 @@
> [...]
> +===================================================================
> +diff --git a/libmpcodecs/ad_spdif.c b/libmpcodecs/ad_spdif.c
> +--- a/libmpcodecs/ad_spdif.c	(revision 38198)
> ++++ b/libmpcodecs/ad_spdif.c	(revision 38199)
> +@@ -298,14 +298,8 @@
> +         if (spdif_ctx->header_written)
> +             av_write_trailer(lavf_ctx);
> +         av_freep(&lavf_ctx->pb);

I find it a bit suspicious that this line remained. (On a quick glance; I don't know the APIs.)
