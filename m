From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] ffmpeg: merge ffmpeg and ffmpeg-full
Date: Thu, 19 Jan 2023 14:21:58 +0000
Message-ID: <204198.rc1081332331@nixpkgs.nixlore.dev>
In-Reply-To: <204198@nixpkgs.nixlore.dev>
References: <204198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204198#discussion_r1081332331
X-GitHub-Login: SuperSandro2000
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

👍🏼
