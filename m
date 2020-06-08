From: "magnetophon" <magnetophon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] Fix breaking change in lv2 1.18.0
Date: Mon, 08 Jun 2020 08:15:15 +0000
Message-ID: <89545.rc436526167@nixpkgs.nixlore.dev>
In-Reply-To: <89545.rc436378013@nixpkgs.nixlore.dev>
References: <89545@nixpkgs.nixlore.dev> <89545.rc436378013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89545#discussion_r436526167
X-GitHub-Login: magnetophon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/drumgizmo/default.nix b/pkgs/applications/audio/drumgizmo/default.nix
> @@ -11,6 +11,9 @@ stdenv.mkDerivation rec {
>      sha256 = "0bpbkzcr3znbwfdk79c14n5k5hh80iqlk2nc03q95vhimbadk8k7";
>    };
>  
> +  # from: http://cgit.drumgizmo.org/plugingizmo.git/commit/?id=be64ddf9da525cd5c6757464efc966052731ba71
> +  patches = [ ./lv2.patch ];

Thanks, but that gives:
```
unpacking sources
unpacking source archive /nix/store/c4di77j7lpw50rmjyyqkf33hvyndas74-drumgizmo-0.9.18.1.tar.gz
source root is drumgizmo-0.9.18.1
setting SOURCE_DATE_EPOCH to timestamp 1571848838 of file drumgizmo-0.9.18.1/plugin/manifest.ttl
patching sources
applying patch /nix/store/76r0hwi5168cczwhxlxpz2d7ygvwbhi1-?id=be64ddf9da525cd5c6757464efc966052731ba71
can't find file to patch at input line 3
Perhaps you used the wrong -p or --strip option?
The text leading up to this was:
--------------------------
|--- a/plugin/plugingizmo/a/pluginlv2.cc
|+++ b/plugin/plugingizmo/b/pluginlv2.cc
--------------------------
File to patch:
Skip this patch? [y]
Skipping patch.
2 out of 2 hunks ignored
can't find file to patch at input line 23
Perhaps you used the wrong -p or --strip option?
The text leading up to this was:
--------------------------
|--- a/plugin/plugingizmo/a/pluginlv2.h
|+++ b/plugin/plugingizmo/b/pluginlv2.h
--------------------------
File to patch:
Skip this patch? [y]
Skipping patch.
2 out of 2 hunks ignored
```
