From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tdesktop: 2.7.5 -> 2.8.0
Date: Sat, 26 Jun 2021 19:16:24 +0000
Message-ID: <128219.rc659213721@nixpkgs.nixlore.dev>
In-Reply-To: <128219.rc659194455@nixpkgs.nixlore.dev>
References: <128219@nixpkgs.nixlore.dev> <128219.rc659194455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128219#discussion_r659213721
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/telegram/tdesktop/tg_owt.nix b/pkgs/applications/networking/instant-messengers/telegram/tdesktop/tg_owt.nix
> @@ -1,30 +1,42 @@
> [...]
> +    # Our libXtst seems broken:
> +    # /nix/store/rd3swxwmzjgjvwhz8svyc8ghc0brq293-libXtst-1.2.3/include/X11/extensions/XTest.h:32:10: fatal error: X11/extensions/XInput.h: No such file or directory
> +    (fetchpatch {
> +      # Copy updated source files.
> +      url = "https://github.com/desktop-app/tg_owt/commit/2c0fbe4d3d1c33d0cc9ff7c112b4db1963bea535.patch";
> +      sha256 = "0apd6hfv3a1s3qy10kjwk4z8bg835cpk0ql9qxjnxf4gq183bhif";
> +      revert = true;
> +      includes = [ "src/modules/desktop_capture/linux/shared_x_display.cc" ];

No idea but that part seemed optional, it only affects `SharedXDisplay::IgnoreXServerGrabs()`.
