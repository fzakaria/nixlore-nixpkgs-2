From: "justinas" <justinas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ffmpeg: add libplacebo
Date: Fri, 17 Feb 2023 11:28:45 +0000
Message-ID: <197979.rc1109668001@nixpkgs.nixlore.dev>
In-Reply-To: <197979.rc1109410001@nixpkgs.nixlore.dev>
References: <197979@nixpkgs.nixlore.dev> <197979.rc1109410001@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197979#discussion_r1109668001
X-GitHub-Login: justinas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/ffmpeg/generic.nix b/pkgs/development/libraries/ffmpeg/generic.nix
> @@ -559,6 +563,7 @@ stdenv.mkDerivation (finalAttrs: {
>    ++ optionals withIconv [ libiconv ] # On Linux this should be in libc, do we really need it?
>    ++ optionals withJack [ libjack2 ]
>    ++ optionals withLadspa [ ladspaH ]
> +  ++ optionals withLibplacebo [ libplacebo vulkan-headers ]

Yes, `libplacebo` requires Vulkan headers. If you remove `vulkan-headers`, the build will fail with a slightly confusing message:
```
ERROR: libplacebo >= 4.192.0 not found using pkg-config
```

as it fails to compile the test program. (see https://github.com/FFmpeg/FFmpeg/blob/aeceefa6220ccb8eac625f78c6fa90d048ccd2de/configure#L6669 , https://github.com/FFmpeg/FFmpeg/blob/aeceefa6220ccb8eac625f78c6fa90d048ccd2de/configure#L1334) 

Not sure why the `vulkan` feature does not require the headers.
