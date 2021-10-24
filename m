From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jami: init 20211005.2.251ac7d
Date: Sun, 24 Oct 2021 14:55:02 +0000
Message-ID: <141264.rc735130469@nixpkgs.nixlore.dev>
In-Reply-To: <141264.patch.6c7a6bf895f8@nixpkgs.nixlore.dev>
References: <141264@nixpkgs.nixlore.dev> <141264.patch.6c7a6bf895f8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141264#discussion_r735130469
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/jami/update.sh b/pkgs/applications/networking/instant-messengers/jami/update.sh
> @@ -0,0 +1,47 @@
> [...]
> +echo -e "Common args for FFmpeg:\n${ffmpeg_args_common}\n"
> +printf "%s\n" ${ffmpeg_args_common} > "$config_dir/ffmpeg_args_common"
> +
> +ffmpeg_args_linux1=$(sed -n '/ifdef HAVE_LINUX/,/ifdef HAVE_ANDROID/p' ${ffmpeg_rules} | sed -n -E 's/.*(--[0-9a-z=_-]+).*/\1/p')
> +ffmpeg_args_linux2=$(sed -n '/# Desktop Linux/,/i386 x86_64/p' ${ffmpeg_rules} | sed -n -E 's/.*(--[0-9a-z=_-]+).*/\1/p')
> +echo -e "Linux args for FFmpeg:\n${ffmpeg_args_linux1}\n${ffmpeg_args_linux2}\n"
> +printf "%s\n" ${ffmpeg_args_linux1} > "$config_dir/ffmpeg_args_linux"
> +printf "%s\n" ${ffmpeg_args_linux2} >> "$config_dir/ffmpeg_args_linux"

```suggestion
echo $ffmpeg_args_linux1 > "$config_dir/ffmpeg_args_linux"
echo $ffmpeg_args_linux2 >> "$config_dir/ffmpeg_args_linux"
```

Using echo here makes to code shorter and easier to understand.
