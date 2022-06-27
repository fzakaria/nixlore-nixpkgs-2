From: "hazel-ocean" <hazel-ocean@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zenith: re-enable aarch64-darwin
Date: Mon, 27 Jun 2022 01:20:09 +0000
Message-ID: <179269.c1166715766@nixpkgs.nixlore.dev>
In-Reply-To: <179269@nixpkgs.nixlore.dev>
References: <179269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179269#issuecomment-1166715766
X-GitHub-Login: hazel-ocean
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note that this step:

> - [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)

Failed as it tried to build the package with nvidia features enabled, which aarch64-darwin does not support. I'm not sure if there's a way to fix that, but it shouldn't be a problem as it's not the default and users would likely understand that enabling the nvidia feature on aarch64-darwin does not make sense.

Here are the logs, but I don't believe this is a problem.

```
 λ nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"                                                                                     zenith-aarch64
these 3 paths will be fetched (0.38 MiB download, 2.19 MiB unpacked):
  /nix/store/c4v4c3qli1y8w7lzb18b48kfkac60477-bash-interactive-5.1-p16-doc
  /nix/store/c7v09lzp9shx23ivjw2fbqryiy7zccrw-bash-interactive-5.1-p16-dev
  /nix/store/l73z7azads7g0zwnhd61llkp857q7a29-nixpkgs-review-2.6.4
copying path '/nix/store/c4v4c3qli1y8w7lzb18b48kfkac60477-bash-interactive-5.1-p16-doc' from 'https://cache.nixos.org'...
copying path '/nix/store/c7v09lzp9shx23ivjw2fbqryiy7zccrw-bash-interactive-5.1-p16-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/l73z7azads7g0zwnhd61llkp857q7a29-nixpkgs-review-2.6.4' from 'https://cache.nixos.org'...
$ git -c fetch.prune=false fetch --no-tags --force https://github.com/NixOS/nixpkgs master:refs/nixpkgs-review/0
remote: Enumerating objects: 12, done.
remote: Counting objects: 100% (8/8), done.
remote: Compressing objects: 100% (3/3), done.
remote: Total 12 (delta 5), reused 6 (delta 5), pack-reused 4
Unpacking objects: 100% (12/12), 10.60 KiB | 374.00 KiB/s, done.
From https://github.com/NixOS/nixpkgs
 * [new branch]              master     -> refs/nixpkgs-review/0
$ git worktree add /Users/david.lewis/.cache/nixpkgs-review/rev-419bf8606a21c623c5376961d3afed8a64971326/nixpkgs 37f4b6bc1c1f0f1bb5dec1a0bd8084dface512df
Preparing worktree (detached HEAD 37f4b6bc1c1)
Updating files: 100% (30861/30861), done.
HEAD is now at 37f4b6bc1c1 Merge pull request #179126 from r-ryantm/auto-update/mariadb-galera
$ nix-env --option system aarch64-darwin -f /Users/david.lewis/.cache/nixpkgs-review/rev-419bf8606a21c623c5376961d3afed8a64971326/nixpkgs -qaP --xml --out-path --show-trace
$ git merge --no-commit --no-ff 419bf8606a21c623c5376961d3afed8a64971326
Automatic merge went well; stopped before committing as requested
$ nix-env --option system aarch64-darwin -f /Users/david.lewis/.cache/nixpkgs-review/rev-419bf8606a21c623c5376961d3afed8a64971326/nixpkgs -qaP --xml --out-path --show-trace --meta
2 packages added:
zenith (init at 0.13.1) zenith-nvidia (init at 0.13.1)

$ nix --experimental-features nix-command build --no-link --keep-going -f /Users/david.lewis/.cache/nixpkgs-review/rev-419bf8606a21c623c5376961d3afed8a64971326/build.nix
error: builder for '/nix/store/iivhqvkgddflylzdjhjf4mkwj3bb1879-zenith-0.13.1.drv' failed with exit code 101;
       last 10 log lines:
       >
       > warning: unused import: `crate::graphics::GraphicsExt`
       >  --> src/render.rs:1:5
       >   |
       > 1 | use crate::graphics::GraphicsExt;
       >   |     ^^^^^^^^^^^^^^^^^^^^^^^^^^^^
       >
       > For more information about this error, try `rustc --explain E0599`.
       > warning: `zenith` (bin "zenith") generated 2 warnings
       > error: could not compile `zenith` due to 3 previous errors; 2 warnings emitted
       For full logs, run 'nix log /nix/store/iivhqvkgddflylzdjhjf4mkwj3bb1879-zenith-0.13.1.drv'.
error: 1 dependencies of derivation '/nix/store/k8mpcbf3a9rzir3izwmhc675gynrv734-review-shell.drv' failed to build
1 package failed to build:
zenith-nvidia

1 package built:
zenith

$ nix-shell /Users/david.lewis/.cache/nixpkgs-review/rev-419bf8606a21c623c5376961d3afed8a64971326/shell.nix
these 6 paths will be fetched (1.55 MiB download, 10.66 MiB unpacked):
  /nix/store/6rphfr15fz8y3m8b98im44ncc3vgzkim-bash-interactive-5.1-p16-man
  /nix/store/fs620hvpb10y0c1r21p4rk6sbsyw5j5r-bash-interactive-5.1-p16-info
  /nix/store/ja4i3arjc9mi56lqlcm21xhdbzr5qa7i-bash-interactive-5.1-p16-dev
  /nix/store/kqq0a2hmafs7sjlixvkdw81blqs8758k-bash-interactive-5.1-p16-doc
  /nix/store/qjswpk38bk16par8z2ir5mz3mvn1q4ph-readline-8.1p2
  /nix/store/y41ayzscjmkl17gxz20bsd2yqz7nkyq9-bash-interactive-5.1-p16
copying path '/nix/store/fs620hvpb10y0c1r21p4rk6sbsyw5j5r-bash-interactive-5.1-p16-info' from 'https://cache.nixos.org'...
copying path '/nix/store/kqq0a2hmafs7sjlixvkdw81blqs8758k-bash-interactive-5.1-p16-doc' from 'https://cache.nixos.org'...
copying path '/nix/store/6rphfr15fz8y3m8b98im44ncc3vgzkim-bash-interactive-5.1-p16-man' from 'https://cache.nixos.org'...
copying path '/nix/store/qjswpk38bk16par8z2ir5mz3mvn1q4ph-readline-8.1p2' from 'https://cache.nixos.org'...
copying path '/nix/store/y41ayzscjmkl17gxz20bsd2yqz7nkyq9-bash-interactive-5.1-p16' from 'https://cache.nixos.org'...
copying path '/nix/store/ja4i3arjc9mi56lqlcm21xhdbzr5qa7i-bash-interactive-5.1-p16-dev' from 'https://cache.nixos.org'...
```
