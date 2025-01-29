From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.disnake: init at 2.10.1
Date: Wed, 29 Jan 2025 01:09:40 +0000
Message-ID: <244121.rc1933071311@nixpkgs.nixlore.dev>
In-Reply-To: <244121.patch.a60cefa0568f@nixpkgs.nixlore.dev>
References: <244121@nixpkgs.nixlore.dev> <244121.patch.a60cefa0568f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244121#discussion_r1933071311
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/disnake/default.nix b/pkgs/development/python-modules/disnake/default.nix
> @@ -0,0 +1,71 @@
> [...]
> +  postPatch =
> +    ''
> +      substituteInPlace "disnake/opus.py" \
> +        --replace "ctypes.util.find_library("opus")" "'${libopus}/lib/libopus.so.0'"
> +    ''
> +    + lib.optionalString withVoice ''
> +      substituteInPlace "disnake/player.py" \
> +        --replace "executable='ffmpeg'" "executable='${ffmpeg}/bin/ffmpeg'"

this substitution is not in evidence

https://github.com/DisnakeDev/disnake/blob/master/disnake/player.py
