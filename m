From: "ylecornec" <ylecornec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Bazel: PATH differs between ctx.actions.run and ctx.actions.run_shell
Date: Tue, 31 Aug 2021 09:31:56 +0000
Message-ID: <94222.c909066837@nixpkgs.nixlore.dev>
In-Reply-To: <94222@nixpkgs.nixlore.dev>
References: <94222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/94222#issuecomment-909066837
X-GitHub-Login: ylecornec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On NixOS, this problem is even more important.

If we follow the steps to reproduce the bug, the build of the `//:using-run` target fails with:

```
bazel-out/host/bin/script: line 3: type: readlink: not found
```

whereas the build of the `//:using-run-shell` target works fine.

## What seems to be happening
Using the bazel `-s` option, we can see that in the case that uses `actions.run`, the script is invoked with an empty environment as such:
```
  exec env - \
  bazel-out/host/bin/script bazel-out/k8-fastbuild/bin/using-run.txt
```

Since the script starts with `#!/usr/bin/env bash` and the `PATH` variable is not defined, env looks for bash in the system default directories returned by `confstr(_CS_PATH)`. (We can observe this value with the `getconf PATH` command which returns `/run/current-system/sw/bin:/bin:/usr/bin` on NixOS).

Since `PATH` is still not set, the system bash will use its hard coded default, which is `/no-such-path` on NixOS and readlink is not found.

## What to do ?

In the `actions.run_shell` case, it seems that the [customBash](https://github.com/NixOS/nixpkgs/blob/180d3bdf0f79fca6b23bf0da4c57fa45406f7d43/pkgs/development/tools/build-managers/bazel/bazel_4/default.nix#L354) binary is explicitly called, which is a wrapper that adds [nix specific default folders](https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/tools/build-managers/bazel/bazel_4/default.nix#L78) to `PATH` and ensures it is set before calling bash.

Should we do something similar in the `action.run` case, i.e. find a way to modify the call to `env` so that `PATH` is always defined and contains these default folders ?

If so do you have some opinions/pointers about the best way to go about it ?

## Metadata

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.57, NixOS, 21.11 (Porcupine)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.15`
 - channels(root): `"nixos-21.11pre309670.253aecf69ed"`
 - channels(stan): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```
