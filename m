From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Can't execute any fish command after 21.05 rebuild.
Date: Wed, 20 Oct 2021 22:40:29 +0000
Message-ID: <142418.c948089989@nixpkgs.nixlore.dev>
In-Reply-To: <142418@nixpkgs.nixlore.dev>
References: <142418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/142418#issuecomment-948089989
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the help and indeed, the problematic lines are in `~/.config/fish/config.fish`:
```
set LS_COLORS 'rs=0:di=01;34:ln=00;34:mh=00:pi=40;33:so=01;35:do=01;35:bd=40;33;01:cd=40;33;01:or=40;31;01:mi=00:su=37;41:sg=30;43:ca=30;41:tw=30;42:ow=34;42:st=37;44:ex=01;32:' $LS_COLORS
set LS_COLORS '*.tar=01;31:*.tgz=01;31:*.arc=01;31:*.arj=01;31:*.taz=01;31:*.lha=01;31:*.lz4=01;31:*.lzh=01;31:*.lzma=01;31:*.tlz=01;31:*.txz=01;31:*.tzo=01;31:*.t7z=01;31:*.zip=01;31:*.z=01;31:*.dz=01;31:*.gz=01;31:*.lrz=01;31:*.lz=01;31:*.lzo=01;31:*.xz=01;31:*.zst=01;31:*.tzst=01;31:*.bz2=01;31:*.bz=01;31:*.tbz=01;31:*.tbz2=01;31:*.tz=01;31:*.deb=01;31:*.rpm=01;31:*.jar=01;31:*.war=01;31:*.ear=01;31:*.sar=01;31:*.rar=01;31:*.alz=01;31:*.ace=01;31:*.zoo=01;31:*.cpio=01;31:*.7z=01;31:*.rz=01;31:*.cab=01;31:*.wim=01;31:*.swm=01;31:*.dwm=01;31:*.esd=01;31:' $LS_COLORS
set LS_COLORS '*.jpg=00;33:*.jpeg=00;33:*.xcf=00;33:*.mjpg=00;33:*.mjpeg=00;33:*.gif=00;33:*.bmp=00;33:*.pbm=00;33:*.pgm=00;33:*.ppm=00;33:*.tga=00;33:*.xbm=00;33:*.xpm=00;33:*.tif=00;33:*.tiff=00;33:*.png=00;33:*.svg=00;33:*.svgz=00;33:*.mng=00;33:*.pcx=00;33:' $LS_COLORS
set LS_COLORS '*.mov=00;35:*.mpg=00;35:*.mpeg=00;35:*.m2v=00;35:*.mkv=00;35:*.webm=00;35:*.webp=00;35:*.ogm=00;35:*.mp4=00;35:*.m4v=00;35:*.mp4v=00;35:*.vob=00;35:*.qt=00;35:*.nuv=00;35:*.wmv=00;35:*.asf=00;35:*.rm=00;35:*.rmvb=00;35:*.flc=00;35:*.avi=00;35:*.fli=00;35:*.flv=00;35:*.gl=00;35:*.dl=00;35: *.xwd=00;35:*.yuv=00;35:*.cgm=00;35:*.emf=00;35:*.ogv=00;35:*.ogx=00;35:' $LS_COLORS
set LS_COLORS '*.mp3=01;35:*.aac=01;35:*.au=01;35:*.flac=01;35:*.m4a=01;35:*.mid=01;35:*.midi=01;35:*.mka=01;35:*.mpc=01;35:*.ogg=01;35:*.ra=01;35:*.wav=01;35:*.oga=01;35:*.opus=01;35:*.spx=01;35:*.xspf=01;35:' $LS_COLORS 
set LS_COLORS '*.pdf=00;36:*.epub=00;36:*.djvu=00;36:' $LS_COLORS
export LS_COLORS

```
With `export LS_COLORS` commented, all nixos generations with `users.users.<user>.shell = pkgs.fish;` enabled work, but uncommenting `export LS_COLORS` causes new instances of fish to fail in those generations. This doesn't happens in the generations build with `uses.users.<user>.shell = pkgs.fish;` disabled, where I can use fish with or without `LS_COLORS` exported.

EDIT: Very strange, I was commenting (using one of the broken nixos generation) all those quoted lines in `~/.config/fish/config.fish` at first (to see what was happening when starting new fish instances..). Just to check out (when writing my last paragraph) I started to comment `export LS_COLORS` only. For some reason doing this solved the problem, maybe when I enabled `export LS_CONFIG` in combination with a shorter string. Now **all** the generations work with all these very long lines uncommented, as usual. I didn't even recompiled nixos, it just started to work "on the fly" after starting fish once with that cfg.
