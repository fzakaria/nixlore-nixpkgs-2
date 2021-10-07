From: "limeytexan" <limeytexan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/multipath: add module for multipath-tools package
Date: Thu, 07 Oct 2021 16:39:31 +0000
Message-ID: <139833.rc724353105@nixpkgs.nixlore.dev>
In-Reply-To: <139833.rc721621598@nixpkgs.nixlore.dev>
References: <139833@nixpkgs.nixlore.dev> <139833.rc721621598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139833#discussion_r724353105
X-GitHub-Login: limeytexan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/multipath.nix b/nixos/modules/services/networking/multipath.nix
> @@ -0,0 +1,575 @@
> [...]
> +
> +    # We do not have systemd in stage-1 boot so must invoke `multipathd`
> +    # with the `-1` argument which disables systemd calls. Invoke `multipath`
> +    # to display the multipath mappings in the output of `journalctl -b`.
> +    boot.initrd.kernelModules = [ "dm-multipath" "dm-service-time" ];
> +    boot.initrd.secrets = {
> +      "/etc/multipath/wwids" = "/etc/multipath/wwids";
> +    };

I did further testing and found that my host was able to mount the multipath iscsi volume over `/nix` without this file being present in the initrd, so I suppose this is somewhat of a moot point and we can remove it. :+1:
