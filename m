From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] beets: 1.4.9 -> unstable-2020-12-22
Date: Sun, 03 Jan 2021 09:41:43 +0000
Message-ID: <108275.rc550981834@nixpkgs.nixlore.dev>
In-Reply-To: <108275.patch.cea2b9eff478@nixpkgs.nixlore.dev>
References: <108275@nixpkgs.nixlore.dev> <108275.patch.cea2b9eff478@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108275#discussion_r550981834
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/audio/beets/default.nix b/pkgs/tools/audio/beets/default.nix
> @@ -217,11 +224,7 @@ in pythonPackages.buildPythonApplication rec {
> [...]
>      sed -i -e 's,\(util\.command_output(\)\([^)]\+\)),\1[b"${ffmpeg_3.bin}/bin/ffmpeg" if args[0] == b"ffmpeg" else args[0]] + \2[1:]),' beetsplug/convert.py
>    '' + optionalString enableReplaygain ''
> -    sed -i -re '
> -      s!^( *cmd *= *b?['\'''"])(bs1770gain['\'''"])!\1${bs1770gain}/bin/\2!
> -    ' beetsplug/replaygain.py
> -    sed -i -e 's/if has_program.*bs1770gain.*:/if True:/' \
> -      test/test_replaygain.py
> +    sed -i -e 's,"ffmpeg","${ffmpeg_3.bin}/bin/ffmpeg",' beetsplug/replaygain.py

How about removing this part, and adding the patch for replaygain above, with:

```nix
  (substituteAll {
    src = ./ffmpeg-replay-gain.patch;
    ffmpeg = lib.getBin ffmpeg;
  })
```

Ideally perhaps the patch should be applied conditionally if replaygain is enabled.
