From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vaapi + i915 is not working (again)
Date: Tue, 09 Feb 2021 14:14:58 +0000
Message-ID: <112031.c775969891@nixpkgs.nixlore.dev>
In-Reply-To: <112031@nixpkgs.nixlore.dev>
References: <112031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/112031#issuecomment-775969891
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Made a try with unstable, result is more interesting:

Something seems wrong there:
> libva info: VA-API version 1.8.0

On my system I have a much more recent VA-API version:
```console
$ vainfo
libva info: VA-API version 1.10.0
libva info: User environment variable requested driver 'iHD'
libva info: Trying to open /run/opengl-driver/lib/dri/iHD_drv_video.so
libva info: Found init function __vaDriverInit_1_10
libva info: va_openDriver() returns 0
vainfo: VA-API version: 1.10 (libva 2.10.0)
vainfo: Driver version: Intel iHD driver for Intel(R) Gen Graphics - 21.1.1 ()
vainfo: Supported profile and entrypoints
[...]
```

> It seems that in unstable postfix _video.so was fixed

Tbh I don't think that was ever an issue.

> @eadwu @primeos what the right fellows to also notify this about?

Unfortunately this part will likely be very difficult. I don't think this is an Nixpkgs issue so you'd have to make sure that you're using the latest software (Linux kernel, libva, iHD, etc.), figure out what's going on/wrong and/or collect useful information, and then report your findings to upstream.

Anyway, if you don't mind I'll close this issue because there's likely nothing we can(/should) do about it in Nixpkgs. But feel free to post updates here if you want.
