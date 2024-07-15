From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] discordpy: fix ffmpeg path substitution
Date: Mon, 15 Jul 2024 14:52:05 +0000
Message-ID: <227670.rc1677962833@nixpkgs.nixlore.dev>
In-Reply-To: <227670.patch.012eaa6af0ce@nixpkgs.nixlore.dev>
References: <227670@nixpkgs.nixlore.dev> <227670.patch.012eaa6af0ce@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227670#discussion_r1677962833
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/discordpy/default.nix b/pkgs/development/python-modules/discordpy/default.nix
> @@ -36,7 +36,7 @@ buildPythonPackage rec {
>        --replace "ctypes.util.find_library('opus')" "'${libopus}/lib/libopus.so.0'"
>    '' + lib.optionalString withVoice ''
>      substituteInPlace "discord/player.py" \
> -      --replace "executable='ffmpeg'" "executable='${ffmpeg}/bin/ffmpeg'"
> +      --replace "executable: str = 'ffmpeg'" "executable: str = '${ffmpeg}/bin/ffmpeg'"

```suggestion
      --replace-fail "executable: str = 'ffmpeg'" "executable: str = '${ffmpeg}/bin/ffmpeg'"
```
