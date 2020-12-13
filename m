From: "nviets" <nviets@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Old cp argument breaks dwarf fortress
Date: Sun, 13 Dec 2020 16:10:20 +0000
Message-ID: <106838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/106838
X-GitHub-Login: nviets
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Dwarf Fortress installs successfully, but it fails on launch. The "--no-preserve" argument of cp in [this line](https://github.com/NixOS/nixpkgs/blob/master/pkgs/games/dwarf-fortress/wrapper/dwarf-fortress-init.in#L23) appears to be out of date.

```
me@computer ~ [1]> dwarf-fortress
Using /home/me/.local/share/df_linux as Dwarf Fortress overlay directory.
If you do any changes in it, don't forget to clean it when updating the game version!
We try to detect changes based on data directories being symbolic links -- keep this in mind.

cp: unrecognized option --no-preserve=all
BusyBox v1.31.1 () multi-call binary.

Usage: cp [OPTIONS] SOURCE... DEST

Copy SOURCE(s) to DEST
	-a	Same as -dpR
	-R,-r	Recurse
	-d,-P	Preserve symlinks (default if -R)
	-L	Follow all symlinks
	-H	Follow symlinks on command line
	-p	Preserve file attributes if possible
	-f	Overwrite
	-i	Prompt before overwrite
	-l,-s	Create (sym)links
	-T	Treat DEST as a normal file
	-u	Copy only newer files
```

Could someone familiar with the expected behavior of the script take a look? @abbradar, @matthewbauer, @cole-h

---
GitHub: https://github.com/NixOS/nixpkgs/issues/106838
