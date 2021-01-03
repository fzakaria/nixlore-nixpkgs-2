From: "lovesegfault" <lovesegfault@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] beets: 1.4.9 -> unstable-2020-12-22
Date: Sun, 03 Jan 2021 10:25:39 +0000
Message-ID: <108275.rc550986571@nixpkgs.nixlore.dev>
In-Reply-To: <108275.rc550985866@nixpkgs.nixlore.dev>
References: <108275@nixpkgs.nixlore.dev> <108275.rc550985866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108275#discussion_r550986571
X-GitHub-Login: lovesegfault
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

Okay, I do not want to bother with fixing this now. I will revert to the sed behavior and it can be solved in a subsequent PR.
