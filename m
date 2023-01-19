From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] ffmpeg: merge ffmpeg and ffmpeg-full
Date: Thu, 19 Jan 2023 14:22:54 +0000
Message-ID: <204198.rc1081333734@nixpkgs.nixlore.dev>
In-Reply-To: <204198.rc1044844518@nixpkgs.nixlore.dev>
References: <204198@nixpkgs.nixlore.dev> <204198.rc1044844518@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204198#discussion_r1081333734
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/ffmpeg/generic.nix b/pkgs/development/libraries/ffmpeg/generic.nix
> @@ -1,205 +1,704 @@
> [...]
> +  # satisfies all dependants in Nixpkgs
> +, withMinimalDeps ? ffmpegVariant == "minimal" || withFullDeps
> +
> +  # Everything enabled; only guarded behind platform exclusivity or brokeness.
> +  # If you need to depend on ffmpeg-full because ffmpeg is missing some feature
> +  # your package needs, you should enable that feature in regular ffmpeg
> +  # instead.
> +, withFullDeps ? ffmpegVariant == "full"

LGTM fine to me. If we notice it does not work out we can always change it later again.

One minor thing: we should assert that it is only one of the three strings we expect.
