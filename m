From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] maintainers/scripts/update.nix: Add support for auto-commiting changes
Date: Sun, 20 Sep 2020 04:56:13 +0000
Message-ID: <98304.c695739462@nixpkgs.nixlore.dev>
In-Reply-To: <98304@nixpkgs.nixlore.dev>
References: <98304@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98304#issuecomment-695739462
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just for giggles I wanted to see what would happen if I tried to update a single package that I know has no upstream changes. This produced an interesting behavior:
```
nix-shell maintainers/scripts/update.nix --argstr path pantheon.elementary-files --argstr commit true
this derivation will be built:
  /nix/store/xqjpibcfa3gz2rgkgp87z76rxfyb4vys-packages.json.drv
these 5 paths will be fetched (1.86 MiB download, 7.80 MiB unpacked):
  /nix/store/5kgdnx38svikwlb50w1fr5187wmikisj-nix-update-0.1
  /nix/store/8p701nmi1papb2wj2z0d9kcgfk6pxsi3-nix-2.3.7
  /nix/store/g2hvjwqbii89p4c23r8g85bq8nh2lpxv-nix-2.3.7-man
  /nix/store/j6bj9lrn1gzn9kznv1x1dzbpz0bbsgfm-nix-prefetch-0.3.1
  /nix/store/xxyc21hh94nsr5rzmbhv29bz23zqah34-busybox-1.31.1-x86_64-unknown-linux-musl
copying path '/nix/store/xxyc21hh94nsr5rzmbhv29bz23zqah34-busybox-1.31.1-x86_64-unknown-linux-musl' from 'https://cache.nixos.org'...
copying path '/nix/store/g2hvjwqbii89p4c23r8g85bq8nh2lpxv-nix-2.3.7-man' from 'https://cache.nixos.org'...
copying path '/nix/store/8p701nmi1papb2wj2z0d9kcgfk6pxsi3-nix-2.3.7' from 'https://cache.nixos.org'...
copying path '/nix/store/j6bj9lrn1gzn9kznv1x1dzbpz0bbsgfm-nix-prefetch-0.3.1' from 'https://cache.nixos.org'...
copying path '/nix/store/5kgdnx38svikwlb50w1fr5187wmikisj-nix-update-0.1' from 'https://cache.nixos.org'...
building '/nix/store/xqjpibcfa3gz2rgkgp87z76rxfyb4vys-packages.json.drv'...

Going to be running update for following packages:
 - elementary-files-4.5.0

Press Enter key to continue...

Running update for:
Preparing worktree (new branch 'update-tmp1bx0ebhz')
HEAD is now at ebd6ab9b4a4 maintainers/scripts/update.nix: run update script with UPDATE_NIX_ATTR_PATH
Preparing worktree (new branch 'update-tmpjyt5h2dd')
HEAD is now at ebd6ab9b4a4 maintainers/scripts/update.nix: run update script with UPDATE_NIX_ATTR_PATH
Preparing worktree (new branch 'update-tmpkjzte7m8')
HEAD is now at ebd6ab9b4a4 maintainers/scripts/update.nix: run update script with UPDATE_NIX_ATTR_PATH
Preparing worktree (new branch 'update-tmpd25vhhi2')
HEAD is now at ebd6ab9b4a4 maintainers/scripts/update.nix: run update script with UPDATE_NIX_ATTR_PATH
 - elementary-files-4.5.0: UPDATING ...
 - elementary-files-4.5.0: DONE, no changes.
...
```

(I should also be wondering how that depended on busybox-1.31.1-x86_64-unknown-linux-musl ???)

- It appears to have created 4 worktrees?
I did check to see if the package was updated in all 4 worktrees and it was in only one.

- It wouldn't exit, I had to `ctrl+c` for it stop and cleanup worktrees

I then tried it with the gnome update script
```
nix-shell maintainers/scripts/update.nix --argstr path gnome3.nautilus --argstr commit true
```

It produced the same behavior where I had to `ctrl+c`, but when I did that I could see the update applied to the branch.
