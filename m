From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wxmaxima: 22.05.0 -> 22.12.0
Date: Thu, 12 Jan 2023 19:24:06 +0000
Message-ID: <210361.c1380901057@nixpkgs.nixlore.dev>
In-Reply-To: <210361@nixpkgs.nixlore.dev>
References: <210361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210361#issuecomment-1380901057
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> 1. Trying to open or save files crashes the application
>    ```
>    (wxmaxima:196949): GLib-GIO-ERROR **: 18:51:23.726: No GSettings schemas are installed on the system
>    ```
>      
>    This is fixed by setting `XDG_DATA_DIRS` as proposed in [appimage-run: GLib-GIO-ERROR**: No GSettings schemas are installed on the system #72282](https://github.com/NixOS/nixpkgs/issues/72282).

Thanks! I am able to reproduce the first issue under Sway. Adding `glib` to buildInputs should also resolve it, and seems less hacky to me. I don't have the second issue on my machine, though.
