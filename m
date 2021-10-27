From: "xaverdh" <xaverdh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: dunst: regression from #142716
Date: Wed, 27 Oct 2021 09:43:10 +0000
Message-ID: <143043.c952736029@nixpkgs.nixlore.dev>
In-Reply-To: <143043@nixpkgs.nixlore.dev>
References: <143043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/143043#issuecomment-952736029
X-GitHub-Login: xaverdh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah the issue is [here](https://github.com/dunst-project/dunst/blob/660fdbad12a11850ec4ae65927f1bfae0f4bd2ca/src/settings.c#L77). If XDG_CONFIG_DIRS is set, `xdg_config_dirs == xdg_cdirs` which is then freed twice, once as `xdg_cdirs` right in the next line and once as `xdg_config_dirs` in line 88.

indeed running
```sh
env XDG_CONFIG_DIRS= /nix/store/9jm16j9hq1392yjandhq1wsjjbxbigv0-dunst-1.7.0/bin/dunst --help
```
does not segfault..

weird enough I can reproduce the segfault precisely if the length of $XDG_CONFIG_DIRS exceeds 23 characters.. but maybe it's just that glibc can only catch the double free if the length is large enough?
