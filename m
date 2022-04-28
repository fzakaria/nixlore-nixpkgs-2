From: "lambdadog" <lambdadog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: pleroma: `pleroma_ctl instance gen` fails due to missing COOKIE file
Date: Thu, 28 Apr 2022 19:16:56 +0000
Message-ID: <170805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/170805
X-GitHub-Login: lambdadog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Pleroma fails to run due to missing cookie file. This causes no issues with the NixOS module as it overloads the pleroma derivation's `cookieFile` argument, but renders the default build unusable without explicitly setting `RELEASE_COOKIE`.

This is an issue due to `pleroma_ctl instance gen`, the intended way to generate a config for a fresh instance, [calling into pleroma](https://git.pleroma.social/pleroma/pleroma/-/blob/f3451e723bbc1adb879908532525d54dba1b601a/rel/files/bin/pleroma_ctl#L156) in order to run. It's worth noting using `pleroma_ctl instance gen` is the intended way to generate a config for the NixOS module and set up the postgresql database [as per the NixOS docs for the module](https://github.com/NixOS/nixpkgs/blob/a3d011eebcee9f70463a68c28b2252073336ed54/nixos/modules/services/networking/pleroma.xml#L9-L20).

### Steps To Reproduce
On nixpkgs master:
```console
$ nix-shell -p pleroma
$ cd $(mktemp -d)
$ pleroma_ctl instance gen --output config.exs --output-psql setup.psql
cat: /nix/store/lxxn1n18k959n8l41fizbi6gqz515xf4-pleroma-2.4.2/releases/COOKIE: No such file or directory
```

### Expected behavior
`pleroma_ctl` running and generating the config.exs and setup.psql files.

### Notify maintainers
@petabyteboy
@ninjatrappeur
@yu-re-ka
@kloenk

### Metadata
```console
[lambdadog@taiga:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.33, NixOS, 22.05 (Quokka), 22.05pre368735.33772708c6d`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.8.0pre20220322_d5d4d98`
 - channels(lambdadog): `"nixpkgs-unstable"`
 - channels(root): `"musnix, nixos"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

I did however explicitly use nixpkgs master for testing this, as so:
```console
[lambdadog@taiga:~]$ nix repl
Welcome to Nix 2.8.0pre20220322_d5d4d98. Type :? for help.

nix-repl> nixpkgs-pleroma = (fetchTarball https://github.com/NixOS/nixpkgs/archive/master.tar.gz)

nix-repl> pkgs-pleroma = import nixpkgs-pleroma {}                                                

nix-repl> :u pkgs-pleroma.pleroma                                                                 
warning: error: plugin-files set after plugins were loaded, you may need to move the flag before the subcommand

[nix-shell:~]$ cd $(mktemp -d)

[nix-shell:/run/user/1000/tmp.ZejW0ys6w5]$ pleroma_ctl instance gen --output config.exs --output-psql setup.psql
cat: /nix/store/lxxn1n18k959n8l41fizbi6gqz515xf4-pleroma-2.4.2/releases/COOKIE: No such file or directory
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/170805
