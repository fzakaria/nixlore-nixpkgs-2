From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jami: init 20211005.2.251ac7d
Date: Sun, 24 Oct 2021 14:54:12 +0000
Message-ID: <141264.rc735130375@nixpkgs.nixlore.dev>
In-Reply-To: <141264.patch.6c7a6bf895f8@nixpkgs.nixlore.dev>
References: <141264@nixpkgs.nixlore.dev> <141264.patch.6c7a6bf895f8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141264#discussion_r735130375
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/jami/update.sh b/pkgs/applications/networking/instant-messengers/jami/update.sh
> @@ -0,0 +1,47 @@
> [...]
> +ffmpeg_args_x86=$(sed -n '/i386 x86_64/,/# End Desktop Linux:/p' ${ffmpeg_rules} | sed -n -E 's/.*(--[0-9a-z=_-]+).*/\1/p')
> +echo -e "x86 args for FFmpeg:\n${ffmpeg_args_x86}\n"
> +printf "%s\n" ${ffmpeg_args_x86} > "$config_dir/ffmpeg_args_x86"
> +
> +# Update pjsip patches
> +pjsip_patches=$(sed -n '/UNPACK/,/HAVE_ANDROID/p' ${src}/daemon/contrib/src/pjproject/rules.mak | sed -n -E 's/.*pjproject\/(00.*patch).*/\1/p')
> +echo -e "Patches for pjsip:\n${pjsip_patches}\n"
> +printf "%s\n" ${pjsip_patches} > "$config_dir/pjsip_patches"

```suggestion
echo $pjsip_patches > "$config_dir/pjsip_patches"
```
