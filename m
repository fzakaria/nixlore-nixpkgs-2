From: "nicoonoclaste" <nicoonoclaste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wl-clipboard: fix image data mime type detection
Date: Wed, 01 May 2024 17:32:58 +0000
Message-ID: <251474.rc1586545031@nixpkgs.nixlore.dev>
In-Reply-To: <251474.patch.61ead5b89000@nixpkgs.nixlore.dev>
References: <251474@nixpkgs.nixlore.dev> <251474.patch.61ead5b89000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251474#discussion_r1586545031
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/wayland/wl-clipboard/default.nix b/pkgs/tools/wayland/wl-clipboard/default.nix
> @@ -21,18 +23,24 @@ stdenv.mkDerivation rec {
> [...]
>    mesonFlags = [
>      "-Dfishcompletiondir=share/fish/vendor_completions.d"
>    ];
>  
> +  # Fix for https://github.com/NixOS/nixpkgs/issues/251261
> +  postInstall = lib.optionalString (!xdg-utils.meta.broken) ''
> +    wrapProgram $out/bin/wl-copy \
> +      --suffix PATH : ${lib.makeBinPath [ xdg-utils ]}

Testing shows this is not quite sufficient:
```
❯ nix-shell --pure -I nixpkgs=. -p wl-clipboard --run bash
[...]

$ wl-copy < some/image.png
WARNING: You don't seem to have a mime-info database. The shared-mime-info package is available from http://freedesktop.org/ at /nix/store/bsgf1j19dv2avdwdfaazd28djg1ggdvh-perl5.38.0-File-MimeInfo-0.30/bin/mimetype line 175.
No mimeinfo database found

$ wl-paste -l
text/plain
text/plain;charset=utf-8
TEXT
STRING
UTF8_STRING
```
