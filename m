From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] soundux: init at 0.2.7
Date: Thu, 11 Aug 2022 18:48:46 +0000
Message-ID: <185858.rc943819278@nixpkgs.nixlore.dev>
In-Reply-To: <185858.patch.28b3bd0395a5@nixpkgs.nixlore.dev>
References: <185858@nixpkgs.nixlore.dev> <185858.patch.28b3bd0395a5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185858#discussion_r943819278
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/soundux/default.nix b/pkgs/applications/audio/soundux/default.nix
> @@ -0,0 +1,136 @@
> [...]
> +      --add-needed libpulse.so \
> +      "$out/bin/soundux"
> +
> +    # Work around upstream bug https://github.com/Soundux/Soundux/issues/435
> +    wrapProgram "$out/bin/soundux" \
> +      --set WEBKIT_DISABLE_COMPOSITING_MODE 1 \
> +      --prefix PATH : ${lib.makeBinPath [ ffmpeg lsb-release ]} \
> +      --prefix PATH : "$out/bin"

```suggestion
      --prefix PATH : ${lib.makeBinPath [ ffmpeg lsb-release ]}:$out/bin \
```
