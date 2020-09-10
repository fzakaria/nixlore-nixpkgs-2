From: "toothbrush" <toothbrush@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] asdf-vm: init at 0.7.8, fn-cli: init at 0.5.99
Date: Thu, 10 Sep 2020 01:33:19 +0000
Message-ID: <92924.c689917476@nixpkgs.nixlore.dev>
In-Reply-To: <92924@nixpkgs.nixlore.dev>
References: <92924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92924#issuecomment-689917476
X-GitHub-Login: toothbrush
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm very keen to have `asdf-vm` in my NixOS, so i tried out your patch rebased on current `master`.  It installs fine, but i'm running into some issues perhaps you know about.  This is running NixOS natively, so Linux, not macOS.

Firstly, it seems there's a dependency missing, because when i try to install Python as follows:
```shellsession
$ asdf plugin add python 
$ asdf install python 3.8.1 
.. lots of output ..
make: ar: No such file or directory
```
I was unable to find a related Nix package providing ar, maybe that's in coreutils?  Anyway, perhaps that should be added as a runtime dependency?  Or perhaps that's not the Nix way -- i'm still learning!

Secondly, i was able to install NodeJS as follows:
```shellsession
$ asdf plugin add nodejs
$ asdf install nodejs 12.18.3 
$ asdf shell nodejs 12.18.3
$ npm
/nix/store/gmkxfwl44lxfr9li8bk9f0qdr5xz8vpv-asdf-vm-0.7.8/asdf-vm/lib/commands/command-exec.bash: line 28: /home/paul/.asdf/installs/nodejs/12.18.3/bin/node: No such file or directory
```
What's really weird is that it seems Zsh is lying -- look at the following:
```shellsession
$ stat /home/paul/.asdf/installs/nodejs/12.18.3/bin/node
  File: /home/paul/.asdf/installs/nodejs/12.18.3/bin/node
  Size: 48646656  	Blocks: 95016      IO Block: 4096   regular file
Device: 1ch/28d	Inode: 1725141     Links: 1
Access: (0755/-rwxr-xr-x)  Uid: ( 1000/    paul)   Gid: (  100/   users)
Access: 2020-09-10 11:31:00.361520349 +1000
Modify: 2020-07-23 01:00:17.000000000 +1000
Change: 2020-09-10 11:27:41.101404973 +1000
 Birth: 2020-09-10 11:27:40.854411014 +1000
```
So it's definitely there :thinking: Here's what i do in my `.zshrc` to make `asdf` available:
```zsh
asdf=$(nix-build --no-out-link '<nixpkgs>' -I nixpkgs=$HOME/nixpkgs -A asdf-vm)
if [[ -d $asdf ]]; then
	. "$asdf/asdf-vm/asdf.sh"
fi
```
Apologies for the long story, but i'm hoping somebody can help please :smile:
