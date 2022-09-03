From: "jhvst" <jhvst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: podman rootless startup: missing dependency in systemd PATH
Date: Sat, 03 Sep 2022 15:33:25 +0000
Message-ID: <138423.c1236144461@nixpkgs.nixlore.dev>
In-Reply-To: <138423@nixpkgs.nixlore.dev>
References: <138423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/138423#issuecomment-1236144461
X-GitHub-Login: jhvst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@binarycode's solution works on file systems which support xattrs. If you are on a filesystem which _does not_ support xattrs, such as `tmpfs` (e.g., you are network booting) and your rootfs is formatted as such, you will receive a dubious error [like in this StackOverflow question](https://stackoverflow.com/q/72651641/2464828):

> Error: writing blob: adding layer with blob "sha256:de63ba066b7c0c23e2434efebcda7800d50d60f33803af9c500f75a69fb76ffa": Error processing tar file(exit status 1): operation not supported

To fix this, follow the StackOverflow answer, i.e., add `--storage-opt "overlay.mount_program=/usr/bin/fuse-overlayfs"` to your container parameters, e.g.:

```nix
{ pkgs, ... }: let
  user = "test";
  group = "test";
  container = "rootless-podman-test";
in {
  systemd.services.rootless-podman-test = {
    path = [ "/run/wrappers" ];
    serviceConfig = {
      User = user;
      Group = group;
      Type = "oneshot";
    };
    script = ''${pkgs.podman}/bin/podman \
      --storage-opt "overlay.mount_program=${pkgs.fuse-overlayfs}/bin/fuse-overlayfs" run \
      --name ${container} --replace --rm docker.io/library/hello-world:latest
    '';
    preStop = "${pkgs.podman}/bin/podman stop ${container}";
  };
  users = {
    groups.${group} = {};
    users.${user} = {
      isNormalUser = true;
      group = group;
    };
  };
}
```

Another option, as mentioned in the StackOverflow answer, is to format your filesystem, or part of it.

Mentioning this in case someone wants to write a PR on the original topic, as the same PR should likely address this edge-case as well.
