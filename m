From: "NobbZ" <NobbZ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Flakes devShells recently broke with weird error
Date: Thu, 16 Sep 2021 15:25:11 +0000
Message-ID: <138157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/138157
X-GitHub-Login: NobbZ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

Trying to enter a devshell for a flake errors weirdly:
```
error: [json.exception.parse_error.101] parse error at line 55, column 178: syntax error while parsing value - invalid string: ill-formed UTF-8 byte; last read: '" \n    local fn=\"$1\";\n    local fd;\n    local magic;\n    exec {fd}< \"$fn\";\n    read -r -n 4 -u \"$fd\" magic;\n    exec {fd}>&-;\n    if [[ \"$magic\" = '�'
```
### Steps To Reproduce

1. Use `nixUnstable` with experimental features for `flakes` and `nix-command` enabled
2. Use `flake.nix` from below
3. run `nix develop` in the flake.

### Expected behavior

A dev shell is entered that has `gcc`

### Additional context

This has been observed so far on `nixpkgs-unstable`, `nixos-unstable` and `master`.

Personall I was able to confirm with the following commits (of which I can't say anmore which branch they belong to:

* 2bb5cbf7f8b99a8d1d6646abe5ab993f6823212f
* cbb95673926205f7a54af97ecfa32bc7be917603
* 47eaf6727bd362dac94eab91b7fdc876642d578b
* 90a37f3ed47fa4d35b077384daec8ad867596ae3

I have to admit though, that we are not sure if this is a problem of `nixUnstable` or `nixpkgs`.

What I can say though we had at least 2 versions of nix (nightly as shown below and `2.4pre20210908_3c56f62`) in the mix and it broke for both of them.

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix shell nixpkgs#nix-info -c nix-info -m
 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.64, NixOS, 21.11 (Porcupine)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.4pre20210915_1ec4efa`
 - channels(root): `"nixos-20.09beta1346.05334ad7852"`
 - channels(demo): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/138157
