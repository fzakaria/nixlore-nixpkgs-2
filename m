From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xpra: Add NVENC support
Date: Wed, 26 May 2021 01:18:41 +0000
Message-ID: <124335.rc639336051@nixpkgs.nixlore.dev>
In-Reply-To: <124335.patch.80e86f8871e3@nixpkgs.nixlore.dev>
References: <124335@nixpkgs.nixlore.dev> <124335.patch.80e86f8871e3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124335#discussion_r639336051
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/X11/xpra/default.nix b/pkgs/tools/X11/xpra/default.nix
> @@ -81,13 +90,14 @@ in buildPythonApplication rec {
> [...]
>    propagatedBuildInputs = with python3.pkgs; [
>      pillow rencode pycrypto cryptography pycups lz4 dbus-python
>      netifaces numpy pygobject3 pycairo gst-python pam
>      pyopengl paramiko opencv4 python-uinput pyxdg
>      ipaddress idna pyinotify
> -  ];
> +  ]
> +  ++ lib.optionals withNvenc (with python3.pkgs; [pynvml pycuda]);

```suggestion
  ] ++ lib.optionals withNvenc (with python3.pkgs; [ pynvml pycuda ]);
```
