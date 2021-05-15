From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mplayer: fix build failure with ffmpeg 4.4
Date: Sat, 15 May 2021 08:29:31 +0000
Message-ID: <123068.c841622467@nixpkgs.nixlore.dev>
In-Reply-To: <123068@nixpkgs.nixlore.dev>
References: <123068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123068#issuecomment-841622467
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 123068` at 960cd687 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  9 packages built successfully:

- devede
- frostwire
- gmtk
- gnome_mplayer
- gopro
- haskellPackages.mplayer-spot
- kmplayer
- mplayer
- vcs

  2 suggestions:

- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Consider adding a comment explaining the purpose of this patch on the line preceeding.
Near pkgs/applications/video/mplayer/default.nix:109:15:
```
    |
109 |   patches = [ ./svn-r38199-ffmpeg44fix.patch ];
    |               ^
```
- error: no-flags-spaces <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/no-flags-spaces.md>

`configureFlags` cannot contain spaces, please use `configureFlagsArray` in Bash.

Near pkgs/applications/video/mplayer/default.nix:144:3:
```
    |
144 |   configureFlags = with lib; [
    |   ^
```
