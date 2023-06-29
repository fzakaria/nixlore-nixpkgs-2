From: "x80486" <x80486@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: JetBrains applications/products installed using JetBrains Toolbox won't start
Date: Thu, 29 Jun 2023 00:16:43 +0000
Message-ID: <240444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/240444
X-GitHub-Login: x80486
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the Bug

I recently installed `jetbrains-toolbox` with Home Manager. I then installed at least 3 applications I commonly use, using JetBrains Toolbox...and not a single one will start. 

### Steps To Reproduce

1. Install `jetbrains-toolbox`
2. Open JetBrains Toolbox and install DataGrip (or any other application/product)
3. Start the application

### Expected Behavior

Applications installed should work.

### Additional Context

This is the error I'm getting in the `journal`:

```shell
Jun 28 18:12:46 uplink jetbrains-idea.desktop[59365]: /home/x80486/.local/share/JetBrains/Toolbox/apps/IDEA-U/ch-0/231.9161.38/bin/idea.sh: line 171: /home/x80486/.local/share/JetBrains/Toolbox/apps/IDEA-U/ch-0/231.9161.38/jbr/bin/java: cannot execute: required file not found
```

And something similar if I try to just run the shell script directly:

```shell
[x80486@uplink:~/.local/share/JetBrains/Toolbox/apps/IDEA-U/ch-0/231.9161.38/bin]$ ./idea.sh 
./idea.sh: line 171: /home/x80486/.local/share/JetBrains/Toolbox/apps/IDEA-U/ch-0/231.9161.38/jbr/bin/java: cannot execute: required file not found
```

### Notify maintainers

@AnatolyPopov

### Metadata

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[x80486@uplink:~]$ nix-shell -p nix-info --run "nix-info -m"
this path will be fetched (0.01 MiB download, 0.05 MiB unpacked):
  /nix/store/5wdlffjhcr4i43sfajxcvx3lvnkryh5y-stdenv-linux
copying path '/nix/store/5wdlffjhcr4i43sfajxcvx3lvnkryh5y-stdenv-linux' from 'https://cache.nixos.org'...
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.35, NixOS, 23.05 (Stoat), 23.05.1375.9790f3242da`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.13.3`
 - channels(x80486): `"home-manager-23.05.tar.gz"`
 - channels(root): `"nixos-23.05"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/240444
