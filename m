From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] ffmpeg: merge ffmpeg and ffmpeg-full
Date: Fri, 09 Dec 2022 21:08:54 +0000
Message-ID: <204198.rc1044844518@nixpkgs.nixlore.dev>
In-Reply-To: <204198@nixpkgs.nixlore.dev>
References: <204198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204198#discussion_r1044844518
X-GitHub-Login: Atemu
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

Please let me know whether this is a sane policy.
