From: "aidalgol" <aidalgol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: firejail.wrappedBinaries has no effect
Date: Fri, 31 Dec 2021 02:25:42 +0000
Message-ID: <152852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/152852
X-GitHub-Login: aidalgol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
`programs.firejail.wrappedBinaries` does not appear to have any effect on whether programs are run under `firejail`.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Add the following to `/etc/nixos/configuration.nix`
  ```nix
  programs.firejail.enable = true;
  programs.firejail.wrappedBinaries = {
    thunderbird = {
      executable = "${lib.getBin pkgs.thunderbird}/bin/thunderbird";
      profile = "${pkgs.firejail}/etc/firejail/thunderbird.profile";
    };
  };
  ```
2. Run `sudo nixos-rebuild switch`
3. In a separate terminal, run `thunderbird`
4. Run `firejail --list`
    See that no sandboxes are listed, even though `thunderbird` should have been run under `firejail`.

### Expected behavior
I expected the command `thunderbird` to run the Thunderbird application through `firejail`, as described in the [option description](https://search.nixos.org/options?channel=21.11&show=programs.firejail.wrappedBinaries&from=0&size=50&sort=relevance&type=packages&query=firejail) for `programs.firejail.wrappedBinaries`.

### Notify maintainers
@peterhoeg 

### Metadata
```console
$ nix-shell -p nix-info --run "nix-info -m"
these paths will be fetched (0.07 MiB download, 0.34 MiB unpacked):
  /nix/store/gd7ihraqqpginv5cmhgk347nfn2iiqkj-bash-interactive-5.1-p8-dev
  /nix/store/k8qjik2a44ljdx48lmin2byz77ssrngk-stdenv-linux
copying path '/nix/store/gd7ihraqqpginv5cmhgk347nfn2iiqkj-bash-interactive-5.1-p8-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/k8qjik2a44ljdx48lmin2byz77ssrngk-stdenv-linux' from 'https://cache.nixos.org'...
 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.88, NixOS, 21.11 (Porcupine)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.16`
 - channels(root): `"nixos-21.11.334921.8588b14a397"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/152852
