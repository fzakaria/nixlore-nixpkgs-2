From: "peigongdsd" <peigongdsd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tracking Issue: Intel MIPI/IPU6 webcam-support
Date: Thu, 02 Jan 2025 10:40:41 +0000
Message-ID: <225743.c2567572019@nixpkgs.nixlore.dev>
In-Reply-To: <225743@nixpkgs.nixlore.dev>
References: <225743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/225743#issuecomment-2567572019
X-GitHub-Login: peigongdsd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hmm, I'd like to report a previously working stuff seems to be broken again after update. Config is:
> 
> ```
>   hardware = {
>     ipu6 = {
>       enable = true;
>       platform = "ipu6epmtl";
>     };
>   };
> ```
> 
> Which is working fine with ipu-drivers version `2024-11-19` and kernel version 6.12.1, but not if switch to `linuxPackages_latest` (which is currently on `6.12.7`). So I had to revert to the older kernel, plus a pinned ipu-drivers version to be safe.
> 
> State of journalctl on broken version:
> 
> ```
> Jan 01 22:05:16 splinter v4l2-relayd-ipu6-start[2145]: [01-01 22:03:33.257] CamHAL[ERR] Failed to open PSYS, error: No such file or directory
> Jan 01 22:05:16 splinter v4l2-relayd-ipu6-start[2145]: [01-01 22:03:33.257] CamHAL[ERR] Failed to initialize Context
> Jan 01 22:05:16 splinter v4l2-relayd-ipu6-start[2145]: [01-01 22:03:33.257] CamHAL[ERR] create PG 187 error
> Jan 01 22:05:16 splinter v4l2-relayd-ipu6-start[2145]: [01-01 22:03:33.257] CamHAL[ERR] Failed to create PGs for executor: ipu6_lb_video_bayer
> Jan 01 22:05:16 splinter v4l2-relayd-ipu6-start[2145]: [01-01 22:03:33.257] CamHAL[ERR] Failed to create pipe for executor:ipu6_lb_video_bayer
> Jan 01 22:05:16 splinter v4l2-relayd-ipu6-start[2145]: [01-01 22:03:33.257] CamHAL[ERR] @configure, create psys executors failed
> Jan 01 22:05:16 splinter v4l2-relayd-ipu6-start[2145]: [01-01 22:03:33.257] CamHAL[ERR] @configure configure psys dag failed:-2147483648
> Jan 01 22:05:16 splinter v4l2-relayd-ipu6-start[2145]: [01-01 22:03:33.257] CamHAL[ERR] Configure processor failed with:-2147483648
> Jan 01 22:05:16 splinter v4l2-relayd-ipu6-start[2145]: [01-01 22:03:33.257] CamHAL[ERR] @configure configure post processor failed with:-2147483648
> Jan 01 22:05:16 splinter v4l2-relayd-ipu6-start[2145]: [01-01 22:03:33.257] CamHAL[ERR] failed to config streams.
> Jan 01 22:05:16 splinter v4l2-relayd-ipu6-start[2145]: [01-01 22:03:33.258] CamHAL[WAR] Failed to open file /run/camera/ov02c10-uf_VIDEO.aiqd, error No such file or directory
> Jan 01 22:05:16 splinter v4l2-relayd-ipu6-start[2145]: [01-01 22:05:16.239] CamHAL[INF] aiqb file name OV02C10_1BG203N3_ADL.aiqb
> Jan 01 22:05:16 splinter v4l2-relayd-ipu6-start[2145]: [01-01 22:05:16.239] CamHAL[INF] aiqb file name OV02C10_1BG203N3_ADL.aiqb
> ```

Could you please share your pinned version via your configuration source code? Thanks a lot.
