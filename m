From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.disnake: init at 2.10.1
Date: Tue, 06 Aug 2024 23:45:17 +0000
Message-ID: <244121.rc1706219271@nixpkgs.nixlore.dev>
In-Reply-To: <244121.patch.a60cefa0568f@nixpkgs.nixlore.dev>
References: <244121@nixpkgs.nixlore.dev> <244121.patch.a60cefa0568f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244121#discussion_r1706219271
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/disnake/default.nix b/pkgs/development/python-modules/disnake/default.nix
> @@ -0,0 +1,68 @@
> [...]
> +      ffmpeg
> +    ];
> +
> +  postPatch = lib.optionalString withVoice ''
> +    substituteInPlace "disnake/opus.py" \
> +      --replace "ctypes.util.find_library('opus')" "'${libopus}/lib/libopus.so.0'"
> +    substituteInPlace "disnake/player.py" \
> +      --replace "executable='ffmpeg'" "executable='${ffmpeg}/bin/ffmpeg'"

I think you want `--replace-fail` -- `--replace` just does nothing if it can't find what it's looking for.

```suggestion
      --replace-fail "ctypes.util.find_library('opus')" "'${libopus}/lib/libopus.so.0'"
    substituteInPlace "disnake/player.py" \
      --replace-fail "executable='ffmpeg'" "executable='${ffmpeg}/bin/ffmpeg'"
```
