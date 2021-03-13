From: "romildo" <romildo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/52] xfce: update to version 4.16
Date: Sat, 13 Mar 2021 15:43:55 +0000
Message-ID: <114567.c798532019@nixpkgs.nixlore.dev>
In-Reply-To: <114567@nixpkgs.nixlore.dev>
References: <114567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114567#issuecomment-798532019
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ```
> builder for '/nix/store/2rjsw7dlq6s0f1zf89zn37rj9g3sbf1z-xmonad-log-applet-xfce4-unstable-2017-09-15.drv' failed with exit code 1; last 10 log lines:
>   configure: error: Package requirements (libxfce4panel-1.0 >= 4.6.0) were not met:
> 
>   No package 'libxfce4panel-1.0' found
> 
>   Consider adjusting the PKG_CONFIG_PATH environment variable if you
>   installed software in a non-standard prefix.
> 
>   Alternatively, you may set the environment variables LIBPANEL_CFLAGS
>   and LIBPANEL_LIBS to avoid the need to call pkg-config.
>   See the pkg-config man page for more details.
> ```

`xmonad-log-applet-xfce4` seems to be unmaintained. The last commit in https://github.com/kalj/xmonad-log-applet was on Sep 15, 2017.

It is not compatible with the new xfce4-panel version.

It was being packaged only by Fedora and Funtoo besides nixpkgs, according to [repology](https://repology.org/project/xmonad-log-applet/versions). And Fedora is just [removing it from their repository](https://src.fedoraproject.org/rpms/xmonad-log-applet/tree/rawhide). Probably we also have no viable alternative other than removing it from nixpkgs.
