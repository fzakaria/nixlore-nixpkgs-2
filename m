From: "aidalgol" <aidalgol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] soundux: init at 0.2.7
Date: Thu, 11 Aug 2022 20:52:59 +0000
Message-ID: <185858.rc943930854@nixpkgs.nixlore.dev>
In-Reply-To: <185858.rc943819138@nixpkgs.nixlore.dev>
References: <185858@nixpkgs.nixlore.dev> <185858.rc943819138@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185858#discussion_r943930854
X-GitHub-Login: aidalgol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/soundux/default.nix b/pkgs/applications/audio/soundux/default.nix
> @@ -0,0 +1,136 @@
> [...]
> +
> +    # Work around upstream bug https://github.com/Soundux/Soundux/issues/435
> +    wrapProgram "$out/bin/soundux" \
> +      --set WEBKIT_DISABLE_COMPOSITING_MODE 1 \
> +      --prefix PATH : ${lib.makeBinPath [ ffmpeg lsb-release ]} \
> +      --prefix PATH : "$out/bin"
> +
> +    ln -s ${yt-dlp}/bin/yt-dlp "$out/bin/youtube-dl"

Done.
