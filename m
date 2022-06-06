From: "necrophcodr" <necrophcodr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] dt-shell-color-scripts: init at 1.0.0
Date: Mon, 06 Jun 2022 20:10:25 +0000
Message-ID: <176537.c1147868779@nixpkgs.nixlore.dev>
In-Reply-To: <176537@nixpkgs.nixlore.dev>
References: <176537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176537#issuecomment-1147868779
X-GitHub-Login: necrophcodr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jakobneufeld it looks like it doesn't entirely work yet? 

```
[steffen@necrophcodr-desktop:~/code/jakobneufield-nixpkgs]$ ./result/bin/colorscript -h
/run/current-system/sw/bin/find: ‘/opt/shell-color-scripts/colorscripts’: No such file or directory
/run/current-system/sw/bin/find: ‘/opt/shell-color-scripts/colorscripts’: No such file or directory
Description: A collection of terminal color scripts.

Usage: colorscript [OPTION] [SCRIPT NAME/INDEX]
  -h, --help, help      Print this help.                                      
  -l, --list, list      List all installed color scripts.                     
  -r, --random, random  Run a random color script.                            
  -e, --exec, exec      Run a specified color script by SCRIPT NAME or INDEX. 
  -b, --blacklist, blacklist    Blacklist a color script by SCRIPT NAME or INDEX.     
  -u, --unblacklist, unblacklist        Unblacklist a color script by SCRIPT NAME or INDEX.   
  -a, --all, all        List the outputs of all colorscripts with their SCRIPT NAME
```

Looks like there's something not quite working with the path to the colorscripts directory. You may want to perform a `substituteInPlace ./colorscript.sh "/opt/shell-color-scripts/colorscripts" "$out/opt/shell-color-scripts/colorscripts"`  in the `installPhase`, before actually installing colorscripts.sh perhaps, although I have not tested that.
