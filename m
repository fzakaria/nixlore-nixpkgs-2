From: "nicoonoclaste" <nicoonoclaste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wl-clipboard: fix image data mime type detection
Date: Thu, 02 May 2024 09:30:06 +0000
Message-ID: <251474.rc1587337325@nixpkgs.nixlore.dev>
In-Reply-To: <251474.rc1586545031@nixpkgs.nixlore.dev>
References: <251474@nixpkgs.nixlore.dev> <251474.rc1586545031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251474#discussion_r1587337325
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

#308333 should fix `xdg-mime`'s missing dependency on `shared-mime-info`
