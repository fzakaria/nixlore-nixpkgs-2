From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gst-plugins-bad: patch nvcodec to check opengl path
Date: Fri, 16 Sep 2022 15:23:40 +0000
Message-ID: <190023.r1110863632@nixpkgs.nixlore.dev>
In-Reply-To: <190023@nixpkgs.nixlore.dev>
References: <190023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190023#pullrequestreview-1110863632
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I cherry-picked this patch into my fork and tested clapper and nyxt:
- clapper can use nvcodec to decode videos, but there is no sound. I guess that is another issue. Logs are:
```console
(.com.github.rafostar.Clapper-wrapped:1700916): Clapper-WARNING **: 22:57:21.360: using legacy video sink
(.com.github.rafostar.Clapper-wrapped:1700916): WARNING **: 22:57:21.376: GstClapper: pipewiresink element not available
```
- nyxt can use nvcodec to decode videos and audio is fine. To let gstreamer use nvcodec, you need to set a high priority for it:
```console
export GST_PLUGIN_FEATURE_RANK=nvmpegvideodec:MAX,nvmpeg2videodec:MAX,nvmpeg4videodec:MAX,nvh264sldec:MAX,nvh264dec:MAX,nvjpegdec:MAX,nvh265sldec:MAX,nvh265dec:MAX,nvvp9dec:MAX
```

Reviewed-by: jian-lin <jian-lin@users.noreply.github.com>
