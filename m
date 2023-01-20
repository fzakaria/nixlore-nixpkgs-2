From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] ffmpeg: merge ffmpeg and ffmpeg-full
Date: Fri, 20 Jan 2023 18:25:51 +0000
Message-ID: <204198.rc1082915983@nixpkgs.nixlore.dev>
In-Reply-To: <204198.rc1081332331@nixpkgs.nixlore.dev>
References: <204198@nixpkgs.nixlore.dev> <204198.rc1081332331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204198#discussion_r1082915983
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/ffmpeg/generic.nix b/pkgs/development/libraries/ffmpeg/generic.nix
> @@ -1,205 +1,641 @@
> [...]
> + */
> +assert buildAvcodec -> buildAvutil; # configure flag since 0.6
> +assert buildAvdevice -> buildAvformat
> +                       && buildAvcodec
> +                       && buildAvutil; # configure flag since 0.6
> +assert buildAvformat -> buildAvcodec && buildAvutil; # configure flag since 0.6
> +assert buildPostproc -> buildAvutil;
> +assert buildSwscale -> buildAvutil;

Note: Not my work. These are ported from ffmpeg-full. I've trimmed them quite a bit.
