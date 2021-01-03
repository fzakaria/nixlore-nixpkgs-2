From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] beets: 1.4.9 -> unstable-2020-12-22
Date: Sun, 03 Jan 2021 10:18:04 +0000
Message-ID: <108275.rc550985866@nixpkgs.nixlore.dev>
In-Reply-To: <108275.patch.cea2b9eff478@nixpkgs.nixlore.dev>
References: <108275@nixpkgs.nixlore.dev> <108275.patch.cea2b9eff478@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108275#discussion_r550985866
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/audio/beets/default.nix b/pkgs/tools/audio/beets/default.nix
> @@ -215,13 +232,7 @@ in pythonPackages.buildPythonApplication rec {
>        s,"mp3val","${mp3val}/bin/mp3val",
>      }' beetsplug/badfiles.py
>    '' + optionalString enableConvert ''
> -    sed -i -e 's,\(util\.command_output(\)\([^)]\+\)),\1[b"${ffmpeg_3.bin}/bin/ffmpeg" if args[0] == b"ffmpeg" else args[0]] + \2[1:]),' beetsplug/convert.py
> -  '' + optionalString enableReplaygain ''
> -    sed -i -re '
> -      s!^( *cmd *= *b?['\'''"])(bs1770gain['\'''"])!\1${bs1770gain}/bin/\2!

./replaygain-default-ffmpeg.patch doesn't include the change done here, equivalent for ffmpeg, which was present in a previous version of the PR.
