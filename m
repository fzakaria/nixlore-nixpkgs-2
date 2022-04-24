From: "dasJ" <dasJ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Systemd shutdown ramfs fixup
Date: Sun, 24 Apr 2022 19:12:47 +0000
Message-ID: <170123.rc857167408@nixpkgs.nixlore.dev>
In-Reply-To: <170123.patch.50925651bb58@nixpkgs.nixlore.dev>
References: <170123@nixpkgs.nixlore.dev> <170123.patch.50925651bb58@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170123#discussion_r857167408
X-GitHub-Login: dasJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/tasks/filesystems/zfs.nix b/nixos/modules/tasks/filesystems/zfs.nix
> @@ -466,6 +466,11 @@ in
>          '') rootPools));
>        };
>  
> +      systemd.shutdownRamfs.contents."/etc/systemd/system-shutdown/zpool".source = pkgs.writeShellScript "zpool" ''

```suggestion
      systemd.shutdownRamfs.contents."/etc/systemd/system-shutdown/zpool".source = pkgs.writeShellScript "zpool-export-shutdown" ''
```
