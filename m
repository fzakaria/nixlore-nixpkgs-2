From: "christoph-blessing" <christoph-blessing@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tracking Issue: Intel MIPI/IPU6 webcam-support
Date: Thu, 21 Nov 2024 11:43:59 +0000
Message-ID: <225743.c2490899367@nixpkgs.nixlore.dev>
In-Reply-To: <225743@nixpkgs.nixlore.dev>
References: <225743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/225743#issuecomment-2490899367
X-GitHub-Login: christoph-blessing
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I updated today and tested the webcam. Firefox sees a "Dummy video device", 20+ "ipu6" devices and an "Intel MIPI Camera" device but none of the ones I tested seem to work. I also get this output in the journal:
```
Nov 21 12:35:31 nixe-work v4l2-relayd-ipu6-start[31814]: [11-21 12:35:29.209] CamHAL[ERR] readlink sysName /sys/dev/char/0:0 failed ret -1.
Nov 21 12:35:31 nixe-work v4l2-relayd-ipu6-start[31814]: [11-21 12:35:29.209] CamHAL[ERR] readlink sysName /sys/dev/char/0:0 failed ret -1.
Nov 21 12:35:31 nixe-work v4l2-relayd-ipu6-start[31814]: [11-21 12:35:29.209] CamHAL[ERR] readlink sysName /sys/dev/char/0:0 failed ret -1.
Nov 21 12:35:31 nixe-work v4l2-relayd-ipu6-start[31814]: [11-21 12:35:29.209] CamHAL[ERR] readlink sysName /sys/dev/char/0:0 failed ret -1.
Nov 21 12:35:31 nixe-work v4l2-relayd-ipu6-start[31814]: [11-21 12:35:29.209] CamHAL[ERR] readlink sysName /sys/dev/char/0:0 failed ret -1.
Nov 21 12:35:31 nixe-work v4l2-relayd-ipu6-start[31814]: [11-21 12:35:29.209] CamHAL[ERR] readlink sysName /sys/dev/char/0:0 failed ret -1.
Nov 21 12:35:31 nixe-work v4l2-relayd-ipu6-start[31814]: [11-21 12:35:29.262] CamHAL[INF] aiqb file name AR0234_TGL_10bits.aiqb
Nov 21 12:35:31 nixe-work v4l2-relayd-ipu6-start[31814]: [11-21 12:35:29.262] CamHAL[INF] aiqb file name AR0234_TGL_10bits.aiqb
Nov 21 12:35:31 nixe-work v4l2-relayd-ipu6-start[31814]: [11-21 12:35:29.262] CamHAL[INF] aiqb file name AR0234_TGL_10bits.aiqb
Nov 21 12:35:31 nixe-work v4l2-relayd-ipu6-start[31814]: [11-21 12:35:29.262] CamHAL[INF] aiqb file name AR0234_TGL_10bits.aiqb
Nov 21 12:35:31 nixe-work v4l2-relayd-ipu6-start[31814]: [11-21 12:35:29.262] CamHAL[INF] aiqb file name AR0234_TGL_10bits.aiqb
Nov 21 12:35:31 nixe-work v4l2-relayd-ipu6-start[31814]: [11-21 12:35:29.262] CamHAL[INF] aiqb file name AR0234_TGL_10bits.aiqb
Nov 21 12:35:31 nixe-work v4l2-relayd-ipu6-start[31814]: [11-21 12:35:29.263] CamHAL[INF] aiqb file name AR0234_TGL_10bits.aiqb
Nov 21 12:35:31 nixe-work v4l2-relayd-ipu6-start[31814]: [11-21 12:35:29.263] CamHAL[INF] aiqb file name AR0234_TGL_10bits.aiqb
Nov 21 12:35:31 nixe-work v4l2-relayd-ipu6-start[31814]: [11-21 12:35:29.266] CamHAL[ERR] Stream config is not supported. format:V4L2_PIX_FMT_NV12 (1920x1080)
Nov 21 12:35:31 nixe-work v4l2-relayd-ipu6-start[31814]: [11-21 12:35:29.266] CamHAL[ERR] @configure, analyzeStream failed
Nov 21 12:35:31 nixe-work v4l2-relayd-ipu6-start[31814]: [11-21 12:35:29.266] CamHAL[ERR] failed to config streams.
Nov 21 12:35:31 nixe-work systemd[1]: v4l2-relayd-ipu6.service: Deactivated successfully.
Nov 21 12:35:31 nixe-work systemd[1]: v4l2-relayd-ipu6.service: Consumed 212ms CPU time, 46.6M memory peak, 1.5M written to disk.
Nov 21 12:35:31 nixe-work systemd[1]: v4l2-relayd-ipu6.service: Scheduled restart job, restart counter is at 8.
Nov 21 12:35:31 nixe-work systemd[1]: Starting Streaming relay for v4l2loopback using GStreamer...
Nov 21 12:35:31 nixe-work systemd[1]: Started Streaming relay for v4l2loopback using GStreamer.
```
