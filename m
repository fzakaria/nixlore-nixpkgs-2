From: "Jayman2000" <Jayman2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?resholve_API:_Can=E2=80=99t_write_keep_directive_with_absolute_?= =?utf-8?q?Nix-store_path?=
Date: Wed, 30 Aug 2023 14:14:12 +0000
Message-ID: <252360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/252360
X-GitHub-Login: Jayman2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
[Resholve’s Nix API](https://github.com/NixOS/nixpkgs/tree/master/pkgs/development/misc/resholve#using-resholves-nix-api) is structured in a way that makes it impossible to write a [keep directive](https://github.com/abathur/resholve/blob/fa79ccac778fb14402a2b1f41ff4ff378e09cf62/docs/resholve.1.txt#L86) for an absolute path that’s in the Nix store.

### Steps To Reproduce
Try to build this Nix expression:
```nix
# 🅭🄍1.0 This file is dedicated to the public domain using the CC0 1.0
# Universal Public Domain Dedication
# <https://creativecommons.org/publicdomain/zero/1.0/>.
with import <nixpkgs> { };

let
  git-rev-parse = "${git}/libexec/git-core/git-rev-parse";
in
resholve.writeScript "example"
{
  keep."${git-rev-parse}" = true;
  inputs = [ ];
  interpreter = "${bash}/bin/bash";
} ''
  ${git-rev-parse} HEAD
''
```
It will give you this error:
```
error: the string '/nix/store/nqdyqplahmhdgz8pzzd5nip17zf3ijzx-git-2.40.1/libexec/git-core/git-rev-parse' is not allowed to refer to a store path (such as '!out!/nix/store/fyxzsx7fd2s35hqhch3l57h2d5z80b4k-git-2.40.1.drv')

       at «none»:0: (source not available)
(use '--show-trace' to show detailed location information)
```
### Expected behavior
That Nix expression builds successfully.

### Additional context
[It looks like the names of attributes can’t contain paths in the Nix store.](https://discourse.nixos.org/t/not-allowed-to-refer-to-a-store-path-error/5226) To workaround this problem, you can use a fake directive…
```nix
# 🅭🄍1.0 This file is dedicated to the public domain using the CC0 1.0
# Universal Public Domain Dedication
# <https://creativecommons.org/publicdomain/zero/1.0/>.
with import <nixpkgs> { };

let
  git-rev-parse = "${git}/libexec/git-core/git-rev-parse";
in
resholve.writeScript "example"
{
  fake.external = [ "${git-rev-parse}" ];
  inputs = [ ];
  interpreter = "${bash}/bin/bash";
} ''
  ${git-rev-parse} HEAD
''
```
…or you can use a keep directive that refers to a variable instead of an absolute path:
```nix
# 🅭🄍1.0 This file is dedicated to the public domain using the CC0 1.0
# Universal Public Domain Dedication
# <https://creativecommons.org/publicdomain/zero/1.0/>.
with import <nixpkgs> { };

let
  git-rev-parse = "${git}/libexec/git-core/git-rev-parse";
in
resholve.writeScript "example"
{
  keep."$git_rev_parse" = true;
  inputs = [ ];
  interpreter = "${bash}/bin/bash";
} ''
  readonly git_rev_parse=${git-rev-parse}
  "$git_rev_parse" HEAD
''
```
### Notify maintainers

@abathur

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.47, NixOS, 23.05 (Stoat), 23.05.3056.ea5234e7073d`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.13.5`
 - channels(root): `"nixos-23.05"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/252360
