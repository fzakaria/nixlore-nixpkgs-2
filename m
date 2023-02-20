From: "iivvaannxx" <iivvaannxx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `nix eval` fails on a very simple example expression of the runCommand builder.
Date: Mon, 20 Feb 2023 17:58:20 +0000
Message-ID: <217340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/217340
X-GitHub-Login: iivvaannxx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
I am new to NIxOS. I was experimenting a little with some Nix commands, in this case the `nix eval` command. I was trying to execute a very simple expression which i found on this [Nix guide](https://ryantm.github.io/nixpkgs/builders/trivial-builders/) about how to use the `runCommand` function. The expression is the example given in the guide, I have this in a `test.nix` file:
```nix
let 

    # Import the Nixpkgs package set
    nixpkgs = import <nixpkgs> {};

in {

    # Define a new derivation
    my-example = nixpkgs.runCommand "my-example" {} ''
        echo My example command is running

        mkdir $out

        echo I can write data to the Nix store > $out/message

        echo I can also run basic commands like:

        echo ls
        ls

        echo whoami
        whoami

        echo date
        date
    '';
}

```
Then, when I run `nix eval -f test.nix` or `nix-instantiate --eval --strict test.nix` I receive the following error:
```
error: anonymous function at /nix/store/snmvj8cfmdn8s2zrj81w7x7z04i9mhj9-nixos-22.11/nixos/pkgs/build-support/fetchurl/boot.nix:5:1 called with unexpected argument 'postFetch'

       at /nix/store/snmvj8cfmdn8s2zrj81w7x7z04i9mhj9-nixos-22.11/nixos/pkgs/build-support/fetchpatch/default.nix:28:1:

           27| in
           28| lib.throwIfNot (excludes == [] || includes == [])
             | ^
           29|   "fetchpatch: cannot use excludes and includes simultaneously"
(use '--show-trace' to show detailed location information)
```
### Steps To Reproduce
Steps to reproduce the behavior:
1. Copy the code snippet into a file and name it `whatevername.nix`.
2. Run `nix eval -f whatevername.nix` and see the error.

### Expected behavior
I don't know exactly what should happen but I think that I should get the path of the resulting derivation to the nix store.

### Screenshots
![image](https://user-images.githubusercontent.com/47715589/220172272-bc7d2ab2-0d2b-4a48-a0a3-181951a048c7.png)

### Additional context
I spent quite some time searching for anything or anyone who had the same problem but the closest thing that I found was an issue from almost 3 years ago [#100863](https://github.com/NixOS/nixpkgs/issues/100863). As I just jumped into NixOS about only a week ago, I apologize if it's some kind of trivial issue or if it's someway my fault.

### Notify maintainers
Didn't find any maintainers. Not sure if I looked in the [right place](https://github.com/NixOS/nixpkgs/blob/master/pkgs/build-support/trivial-builders.nix) though.

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.94, NixOS, 22.11 (Raccoon), 22.11.20230217.de5448d`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.11.1`
 - channels(ivan): `"home-manager-22.11.tar.gz"`
 - channels(root): `"nixos-22.11"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/217340
