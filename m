From: "YellowOnion" <YellowOnion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] bcachefs: 2023-06-28 -> 2023-09-22
Date: Fri, 22 Sep 2023 11:15:06 +0000
Message-ID: <256638.rc1334244619@nixpkgs.nixlore.dev>
In-Reply-To: <256638.patch.282a02c5da61@nixpkgs.nixlore.dev>
References: <256638@nixpkgs.nixlore.dev> <256638.patch.282a02c5da61@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256638#discussion_r1334244619
X-GitHub-Login: YellowOnion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/tasks/filesystems/bcachefs.nix b/nixos/modules/tasks/filesystems/bcachefs.nix
> @@ -51,28 +42,29 @@ in
> [...]
> +        "mount.bcachefs" = "${pkgs.bcachefs-tools}/bin/mount.bcachefs";
>        };
> -
>        boot.initrd.extraUtilsCommands = lib.mkIf (!config.boot.initrd.systemd.enable) ''
>          copy_bin_and_libs ${pkgs.bcachefs-tools}/bin/bcachefs
> -        copy_bin_and_libs ${mountCommand}/bin/mount.bcachefs
> +        substitute ${pkgs.bcachefs-tools}/bin/mount.bcachefs $out/bin/mount.bcachefs \
> +          --replace '${pkgs.bash}/bin/sh' /bin/sh                                    \

I just found that this assumes that `mount.bcachefs` uses the bash from `pkgs`, which isn't always the case if we're using an overlay from a different source (i.e. using bcachefs from unstable, and system from stable)
