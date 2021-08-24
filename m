From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ZFS: expand on boot
Date: Tue, 24 Aug 2021 18:19:39 +0000
Message-ID: <135568.rc695093228@nixpkgs.nixlore.dev>
In-Reply-To: <135568.patch.4bb4bcc30c7f@nixpkgs.nixlore.dev>
References: <135568@nixpkgs.nixlore.dev> <135568.patch.4bb4bcc30c7f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135568#discussion_r695093228
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/tasks/filesystems/zfs.nix b/nixos/modules/tasks/filesystems/zfs.nix
> @@ -609,6 +620,90 @@ in
> [...]
> +        # ZFS has no way of enumerating just devices in a pool in a way
> +        # that 'zpool online -e' supports. Thus, we've implemented a
> +        # bit of a strange approach of highlighting just devices.
> +        # See: https://github.com/openzfs/zfs/issues/12505
> +        script = let
> +          zpoolScripts = pkgs.writeScriptBin "device-highlighter" ''
> +            #!/bin/sh
> +

```suggestion
          zpoolScripts = pkgs.writeShellScriptBin "device-highlighter" ''
```
