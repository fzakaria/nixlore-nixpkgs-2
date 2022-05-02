From: "PaulGrandperrin" <PaulGrandperrin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GNOME 42: gnome-online-accounts fails to load any webkit view after upgrade
Date: Mon, 02 May 2022 14:17:08 +0000
Message-ID: <169201.c1114946316@nixpkgs.nixlore.dev>
In-Reply-To: <169201@nixpkgs.nixlore.dev>
References: <169201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/169201#issuecomment-1114946316
X-GitHub-Login: PaulGrandperrin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, I tried:
```fish
set cmd (dirname (dirname (readlink -f (type -p gnome-control-center))))/libexec/gnome-control-center-goa-helper;WEBKIT_DISABLE_COMPOSITING_MODE=1 WEBKIT_FORCE_SANDBOX=0 GST_PLUGIN_SYSTEM_PATH_1_0=(nix eval --raw n#gst_all_1.gstreamer.out)/lib/gstreamer-1.0:(nix eval --raw n#gst_all_1.gst-plugins-good)/lib/gstreamer-1.0 $cmd create-account google wayland:0
```
(syntax is different because i use fish and flakes)

and it still doesn't work...

Thanks to the `WEBKIT_DISABLE_COMPOSITING_MODE` the dialog displays the webpage for a little while and then it freezes..

The console shows this:
```
EGLDisplay Initialization failed: EGL_NOT_INITIALIZED
Cannot create EGL context: invalid display (last error: EGL_SUCCESS)
Failed to create account: Dialog was dismissed
```
