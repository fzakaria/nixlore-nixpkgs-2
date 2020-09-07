From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: How to use xrdp with pantheon desktop?
Date: Mon, 07 Sep 2020 15:17:36 +0000
Message-ID: <97358.c688388009@nixpkgs.nixlore.dev>
In-Reply-To: <97358@nixpkgs.nixlore.dev>
References: <97358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/97358#issuecomment-688388009
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since

```
services.xrdp.enable = true;
services.xrdp.defaultWindowManager = "${pkgs.xfce4-12.xfce4-session}/bin/xfce4-session";
services.xserver.desktopManager.xfce.enable = true;
```

works, i tried

```
  services.xrdp.enable = true;
  services.xrdp.defaultWindowManager = "${pkgs.pantheon.elementary-session-settings}/libexec/pantheon";
  services.xserver.desktopManager.pantheon.enable = true;
```

when i connect with remmina, i get a black window, that crashes after few seconds...

xrdp log:

```
Sep 07 17:13:36 zipper xrdp[2694]: [20200907-17:12:39] [DEBUG] return value from xrdp
Sep 07 17:13:36 zipper xrdp[2840]: [20200907-17:12:39] [DEBUG] return value from xrdp
Sep 07 17:13:36 zipper xrdp[2840]: -port parameter found, ini override [3389]
Sep 07 17:13:36 zipper xrdp[2840]: --config parameter found [/nix/store/0jw9ccf0wjh0rj9b389wb5y1c7qqr24w-xrdp.conf/xrdp.ini]
Sep 07 17:13:36 zipper xrdp[2840]: logging configuration:
Sep 07 17:13:36 zipper xrdp[2840]:         LogFile:       /dev/null
Sep 07 17:13:36 zipper xrdp[2840]:         LogLevel:      4
Sep 07 17:13:36 zipper xrdp[2840]:         EnableSyslog:  0
Sep 07 17:13:36 zipper xrdp[2840]:         SyslogLevel:   4
Sep 07 17:13:36 zipper xrdp[2840]: [20200907-17:11:15] [INFO ] starting xrdp with pid 1632
Sep 07 17:13:36 zipper xrdp[2840]: [20200907-17:11:15] [INFO ] listening to port 3389 on 0.0.0.0
Sep 07 17:13:36 zipper xrdp[2840]: [20200907-17:12:17] [INFO ] Socket 11: AF_INET6 connection received from ::ffff:10.0.4.12 port 55584
Sep 07 17:13:36 zipper xrdp[2840]: [20200907-17:12:17] [DEBUG] Closed socket 11 (AF_INET6 ::ffff:10.0.0.52 port 3389)
Sep 07 17:13:36 zipper xrdp[2840]: [20200907-17:12:38] [INFO ] Socket 11: AF_INET6 connection received from ::ffff:10.0.4.12 port 55586
Sep 07 17:13:36 zipper xrdp[2840]: [20200907-17:12:38] [DEBUG] Closed socket 11 (AF_INET6 ::ffff:10.0.0.52 port 3389)
Sep 07 17:13:36 zipper xrdp[2840]: [20200907-17:13:34] [INFO ] Socket 11: AF_INET6 connection received from ::ffff:10.0.4.12 port 55588
Sep 07 17:13:36 zipper xrdp[2840]: [20200907-17:13:34] [DEBUG] Closed socket 10 (AF_INET6 :: port 3389)
Sep 07 17:13:36 zipper xrdp[2840]: [20200907-17:13:34] [DEBUG] TLSv1.3 enabled
Sep 07 17:13:36 zipper xrdp[2840]: [20200907-17:13:34] [DEBUG] TLSv1.2 enabled
Sep 07 17:13:36 zipper xrdp[2840]: [20200907-17:13:34] [DEBUG] Security layer: requested 3, selected 1
Sep 07 17:13:36 zipper xrdp[2840]: ssl_tls_accept: TLS connection accepted
Sep 07 17:13:36 zipper xrdp[2840]: colorDepth 0xca01 (0xca00 4bpp 0xca01 8bpp)
Sep 07 17:13:36 zipper xrdp[2840]: [20200907-17:13:34] [INFO ] connected client computer name: gaming
Sep 07 17:13:36 zipper xrdp[2840]: postBeta2ColorDepth 0xca01 (0xca00 4bpp 0xca01 8bpp 0xca02 15bpp 0xca03 16bpp 0xca04 24bpp)
Sep 07 17:13:36 zipper xrdp[2840]: highColorDepth 0x0018 (0x0004 4bpp 0x0008 8bpp 0x000f 15bpp 0x0010 16 bpp 0x0018 24bpp)
Sep 07 17:13:36 zipper xrdp[2840]: supportedColorDepths 0x000f (0x0001 24bpp 0x0002 16bpp 0x0004 15bpp 0x0008 32bpp)
Sep 07 17:13:36 zipper xrdp[2840]: earlyCapabilityFlags 0x0523 (0x0002 want32)
Sep 07 17:13:36 zipper xrdp[2840]: got client client connection type 0x00000006
Sep 07 17:13:36 zipper xrdp[2840]: xrdp_sec_process_mcs_data_CS_SECURITY:
Sep 07 17:13:36 zipper xrdp[2840]:   client and server support none crypt, using none crypt
Sep 07 17:13:36 zipper xrdp[2840]: [20200907-17:13:34] [INFO ] adding channel item name rdpdr chan_id 1004 flags 0xc0800000
Sep 07 17:13:36 zipper xrdp[2840]: [20200907-17:13:34] [INFO ] adding channel item name rdpsnd chan_id 1005 flags 0xc0000000
Sep 07 17:13:36 zipper xrdp[2840]: [20200907-17:13:34] [INFO ] adding channel item name cliprdr chan_id 1006 flags 0xc0a00000
Sep 07 17:13:36 zipper xrdp[2840]: [20200907-17:13:34] [INFO ] addin0800000
Sep 07 17:13:36 zipper xrdp[2840]: error unknown xrdp_sec_process_mcs_data tag 0xc006 size 8
Sep 07 17:13:36 zipper xrdp[2840]: error unknown xrdp_sec_process_mcs_data tag 0xc00a size 8
Sep 07 17:13:36 zipper xrdp[2840]: xrdp_sec_out_mcs_data: using no security
Sep 07 17:13:36 zipper xrdp[2840]: xrdp_load_keyboard_layout: keyboard_type [4] keyboard_subtype [0]
Sep 07 17:13:36 zipper xrdp[2840]: xrdp_load_keyboard_layout: model [] variant [] layout [de] options []
Sep 07 17:13:36 zipper xrdp[2840]: [20200907-17:13:35] [INFO ] TLS connection established from ::ffff:10.0.4.12 port 55588: TLSv1.3 with cipher TLS_AES_256_GCM_SHA384
Sep 07 17:13:36 zipper xrdp[2840]: xrdp_caps_process_order: not enough orders supported by client, using painter.
Sep 07 17:13:36 zipper xrdp[2840]: xrdp_caps_process_pointer: client supports new(color) cursor
Sep 07 17:13:36 zipper xrdp[2840]: xrdp_caps_process_glyphcache: support level 0
Sep 07 17:13:36 zipper xrdp[2840]: xrdp_process_offscreen_bmpcache: support level 1 cache size 7864320 MB cache entries 2000
Sep 07 17:13:36 zipper xrdp[2840]: xrdp_caps_process_surface_cmds:
Sep 07 17:13:36 zipper xrdp[2840]:   cmdFlags 0x00000052
Sep 07 17:13:36 zipper xrdp[2840]: xrdp_caps_process_frame_ack:
Sep 07 17:13:36 zipper xrdp[2840]:   max_unacknowledged_frame_count 2
Sep 07 17:13:36 zipper xrdp[2840]: xrdp_caps_process_confirm_active: not enough orders supported by client, client wants off screen bitmap but offscreen bitmaps disabled
Sep 07 17:13:36 zipper xrdp[2840]: yeah, up_and_running
Sep 07 17:13:36 zipper xrdp[2840]: xrdp_channel_drdynvc_start:
Sep 07 17:13:36 zipper xrdp[2840]: xrdp:xrdp_bitmap [1763781497]: xrdp_bitmap_create: noorders
Sep 07 17:13:36 zipper xrdp[2840]: [20200907-17:13:35] [DEBUG] xrdp_00000b18_wm_login_mode_event_00000001
Sep 07 17:13:36 zipper xrdp[2840]: xrdp:xrdp_mm [1763781501]: xrdp_mm_create: bpp 32 mcs_connection_type 6 jpeg_codec_id 0 v3_codec_id 0 rfx_codec_id 0 h264_codec_id 0
Sep 07 17:13:36 zipper xrdp[2840]: [20200907-17:13:35] [INFO ] Loading keymap file /nix/store/0jw9ccf0wjh0rj9b389wb5y1c7qqr24w-xrdp.conf/km-00000407.ini
Sep 07 17:13:36 zipper xrdp[2840]: [20200907-17:13:35] [WARN ] local keymap file for 0x00000407 found and doesn't match built in keymap, using local keymap file
Sep 07 17:13:36 zipper xrdp[2840]: xrdp_wm_login_mode_changed: login_mode is 0
Sep 07 17:13:36 zipper xrdp[2840]: in xrdp_wm_init:
Sep 07 17:13:36 zipper xrdp[2840]: xrdp_wm_init: channel rdpdr channel id 0 is allowed
Sep 07 17:13:36 zipper xrdp[2840]: xrdp_wm_init: channel rdpsnd channel id 1 is allowed
Sep 07 17:13:36 zipper xrdp[2840]: xrdp_wm_init: channel cliprdr channel id 2 is allowed
Sep 07 17:13:36 zipper xrdp[2840]: xrdp_wm_init: channel drdynvc channel id 3 is allowed
Sep 07 17:13:36 zipper xrdp[2840]: out xrdp_wm_init:
Sep 07 17:13:36 zipper xrdp[2840]: xrdp_wm_login_mode_changed: login_mode is 2
Sep 07 17:13:36 zipper xrdp[2840]: [20200907-17:13:35] [DEBUG] xrdp_wm_log_msg: connecting to sesman ip 127.0.0.1 port 3350
Sep 07 17:13:36 zipper xrdp[2840]: connecting to sesman ip 127.0.0.1 port 3350
Sep 07 17:13:36 zipper xrdp[2840]: [20200907-17:13:36] [INFO ] xrdp_wm_log_msg: sesman connect ok
Sep 07 17:13:36 zipper xrdp[2840]: sesman connect ok
```
