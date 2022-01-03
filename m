From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] Citra: Refactor & Update
Date: Mon, 03 Jan 2022 16:21:01 +0000
Message-ID: <152936.rc777574234@nixpkgs.nixlore.dev>
In-Reply-To: <152936.patch.96ade2d878f2@nixpkgs.nixlore.dev>
References: <152936@nixpkgs.nixlore.dev> <152936.patch.96ade2d878f2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152936#discussion_r777574234
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/emulators/citra/base.nix b/pkgs/misc/emulators/citra/base.nix
> @@ -0,0 +1,215 @@
> [...]
> +    "-DENABLE_COMPATIBILITY_LIST_DOWNLOAD=OFF" # Sacrifices reproducibility
> +    "-DCITRA_ENABLE_COMPATIBILITY_REPORTING=ON"
> +    "-DENABLE_FFMPEG_VIDEO_DUMPER=ON"
> +    "-DENABLE_QT_TRANSLATION=ON"
> +    "-DUSE_SYSTEM_BOOST=ON"
> +    "-GNinja"
> +    "-Wno-dev"
> +    (if discordSupport then "-DUSE_DISCORD_PRESENCE=ON" else "-DUSE_DISCORD_PRESENCE=OFF")

```suggestion
    "-DUSE_DISCORD_PRESENCE=${if discordSupport then "ON" else "OFF"}"
```
