From: "gytis-ivaskevicius" <gytis-ivaskevicius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_Add_'extraLdPath'_option_to_JetBrains_products_?= =?utf-8?q?&_Fix_JDK_download_fea=E2=80=A6?=
Date: Tue, 16 Feb 2021 19:22:38 +0000
Message-ID: <112268.c780062673@nixpkgs.nixlore.dev>
In-Reply-To: <112268@nixpkgs.nixlore.dev>
References: <112268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112268#issuecomment-780062673
X-GitHub-Login: gytis-ivaskevicius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just realized that this fixes the issue only due to this Lil script that I had for ages in my config:
```nix
 system.activationScripts.ldso = lib.stringAfter [ "usrbinenv" ] ''
    mkdir -m 0755 -p /lib64
    ln -sfn ${pkgs.glibc.out}/lib64/ld-linux-x86-64.so.2 /lib64/ld-linux-x86-64.so.2.tmp
    mv -f /lib64/ld-linux-x86-64.so.2.tmp /lib64/ld-linux-x86-64.so.2 # atomically replace
  '';
  ```
which makes me question if this PR is valid.... :/

On one hand, it does not fix the problem (and to me, it seems that there is no fix without changes on JetBrain's side). On another hand, this  PR makes it (much) easier to get this Intellij feature to work on NixOS.

Also, may I add that the `/lib64/ld-linux-x86-64.so.2` is also necessary for certain `gradle`/`maven` plugins to work which makes it necessary in some cases.

TL;DR: I guess I would still rather have this PR merged especially since it does not add any extra dependencies but I would understand if it were to get rejected.


**EDIT:**
Does not work with `ld-nix` since Intelij gets rid of most env variables. Error:
```
Abnormal build process termination: 
/home/gytis/.jdks/openjdk-15.0.2/bin/java -Xmx700m -Djava.awt.headless=true -Djdt.compiler.useSingleThread=true ......whole metric ton of arguments....
cannot execute /home/gytis/.jdks/openjdk-15.0.2/bin/java: NIX_LD or NIX_LD_x86_64-linux is not set
```
From my point of view, this makes this PR the only "sane" option to persist this feature. Other options:
1. Set global LD_LIBRARY_PATH
2. Execute application from FHS env
3. `overrideAttrs` whole stage
All three of these options have obvious downsides. Can we please merge it? :/
