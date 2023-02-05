From: "elzorrorebelde" <elzorrorebelde@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: ulauncher does not show installed apps
Date: Sun, 05 Feb 2023 03:45:25 +0000
Message-ID: <214668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/214668
X-GitHub-Login: elzorrorebelde
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Ulauncher fails to display installed apps from NixOS

### Steps To Reproduce
Install `spotify`, `notion-app-enhance` or `minecraft-launcher`.

### Expected behavior
I should be able to invoke Ulauncher and see any of the above apps, [it can read `.desktop` files from the usual locations](https://github.com/Ulauncher/Ulauncher/issues/421#issuecomment-526562403)

### Screenshots
If applicable, add screenshots to help explain your problem.

### Additional context
I use an script to symlink what's on `/home/jorge/.nix-profile/share/applications` to `~/.local/share/applications`, take a look:

```sh
#!/usr/bin/env sh

set -e +x

export LOCALSHAREAPPS=~/.local/share/applications
export NIXSHAREAPPS=~/.nix-profile/share/applications

find $LOCALSHAREAPPS -iname 'nix-*.desktop' -delete;

for app in $(ls $NIXSHAREAPPS)
do
    ln -s $NIXSHAREAPPS/$app $LOCALSHAREAPPS/nix-$app;
done

update-desktop-database -v $LOCALSHAREAPPS;
```

Despite this, ulauncher still fails to show these symlinked apps.

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
❯ nix-shell -p nix-info --run "nix-info -m"
bash: warning: setlocale: LC_ALL: cannot change locale (es_CR.UTF-8)
/nix/store/pj1hnyxhcsw1krmhnbb9rjvqssbzliw8-bash-5.2-p15/bin/bash: warning: setlocale: LC_ALL: cannot change locale (es_CR.UTF-8)
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.7-arch1-1, EndeavourOS, noversion, 2022.09.10`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.13.2`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/214668
