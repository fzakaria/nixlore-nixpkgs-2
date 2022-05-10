From: "mhwombat" <mhwombat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: spaceship not installed properly after upgrade - $fpath issue?
Date: Tue, 10 May 2022 16:45:37 +0000
Message-ID: <172213.c1122635452@nixpkgs.nixlore.dev>
In-Reply-To: <172213@nixpkgs.nixlore.dev>
References: <172213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/172213#issuecomment-1122635452
X-GitHub-Login: mhwombat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The infomation that you provide shows spacing-prompt can be found by zsh.

Assuming you mean spaceship-prompt, I don't think that's correct. In the shell I launched before nixos-upgrade, `prompt -l ` does find the theme. But **in the shell I launched after nixos-upgrade, it doesn't find the spaceship theme** and a lot of directories seem to be missing from `$fpath`. I think that's the crux of the problem.

> I think the problem may be caused by your zsh configuration.

To test that, I deleted my .zshrc and started a new terminal. **With no configuration, the problem still exists**: the spaceship theme isn't found.
```console
> prompt -l
Currently available prompt themes:
adam1 adam2 bart bigfade clint default elite2 elite fade fire off oliver pws redhat restore suse walters zefram
> echo $fpath
/nix/store/9har53kbyf8b13d9h5kdywkiiwr17a9i-zsh-5.8.1/share/zsh/5.8.1/functions
```
**I can select other themes without problems, but not spaceship.**
```console
amy@wombat11k:~/ > prompt adam1
amy@wombat11k ~ % prompt bart
wombat11k [prompt bart] ~                                                                                                                                                                                                                                                    5:32
amy@wombat11k ~ % prompt fire
█▓▒░amy@wombat11k░▒▓██▓▒░ Tue May 10 05:33:10
~/ prompt pws
5:33% prompt zefram
[5.8.1]amy@wombat11k:~> prompt spaceship
Usage: prompt <options>
Options:
    -c              Show currently selected theme and parameters
    -l              List currently available prompt themes
    -p [<themes>]   Preview given themes (defaults to all)
    -h [<theme>]    Display help (for given theme)
    -s <theme>      Set and save theme
    <theme>         Switch to new theme immediately (changes not saved)

Use prompt -h <theme> for help on specific themes.
[5.8.1]amy@wombat11k:~>
```
> I suggest that you can open zsh with set -x to check what happened really which may show some error messages.

I tried that, but I don't see any error messages.
```console
[5.8.1]amy@wombat11k:~> set -x
+/run/current-system/sw/bin/zsh:13> set -x
+prompt_zefram_precmd:1> local exitstatus=0
+prompt_zefram_precmd:2> setopt localoptions noxtrace noksharrays
[5.8.1]amy@wombat11k:~> zsh
+/run/current-system/sw/bin/zsh:14> zsh
amy@wombat11k:~/ > promptinit
amy@wombat11k:~/ > prompt -l
Currently available prompt themes:
adam1 adam2 bart bigfade clint default elite2 elite fade fire off oliver pws redhat restore suse walters zefram
amy@wombat11k:~/ > prompt spaceship
Usage: prompt <options>
Options:
    -c              Show currently selected theme and parameters
    -l              List currently available prompt themes
    -p [<themes>]   Preview given themes (defaults to all)
    -h [<theme>]    Display help (for given theme)
    -s <theme>      Set and save theme
    <theme>         Switch to new theme immediately (changes not saved)

Use prompt -h <theme> for help on specific themes.
```
