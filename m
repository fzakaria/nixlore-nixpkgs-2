From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] dockerTools.buildImage: Handle base images w/ duplicate rootfs diffs
Date: Sat, 04 Feb 2023 14:23:21 +0000
Message-ID: <214438.rc1096542904@nixpkgs.nixlore.dev>
In-Reply-To: <214438.patch.84e04ccf8570@nixpkgs.nixlore.dev>
References: <214438@nixpkgs.nixlore.dev> <214438.patch.84e04ccf8570@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214438#discussion_r1096542904
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/docker/default.nix b/pkgs/build-support/docker/default.nix
> @@ -259,13 +259,14 @@ rec {
>  
>              mkdir -p image/$extractionID/layer
>              tar -C image/$extractionID/layer -xpf image/$layerTar
> -            rm image/$layerTar

We could keep the max disk space low by keeping this `rm`.

What if we preprocess the list instead?

Here's a filter we could apply to the `layer-list` file

```shell
function dedup() {
  declare -A seen
  while read ln; do
    if [[ -z "${seen["$ln"]:-}" ]]; then
      echo "$ln"; seen["$ln"]=1
    fi
  done
}
```

Use tac to keep the last instead of the first.

```console
$ (echo 1; echo a; echo 2; echo a; echo 3;) | tac | dedup | tac
1
2
a
3
```

This might even be more consistent with docker overlayfs behavior if `tar` were to not entirely replace some fs nodes. So not sure if that applies, but if it does, it's another benefit.
