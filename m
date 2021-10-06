From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/multipath: add module for multipath-tools package
Date: Wed, 06 Oct 2021 15:56:48 +0000
Message-ID: <139833.rc723426420@nixpkgs.nixlore.dev>
In-Reply-To: <139833.rc721621598@nixpkgs.nixlore.dev>
References: <139833@nixpkgs.nixlore.dev> <139833.rc721621598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139833#discussion_r723426420
X-GitHub-Login: grahamc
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

There are different approaches that would also work. For example, a user could use `boot.initrd.extraFiles` to add the wwids file: https://github.com/flox/nixpkgs/pull/1/files#diff-9cdef7ae516a9fd962a15cb7cdf9a7c58dbfccfad5207b1b9b708f5545a6232dR160 or they may choose to embed it using initrd secrets, or other mechanisms unknown to us. The decision to add secrets in the module itself is choosing a specific implementation policy that doesn't generically apply. Indeed, the test I was able to put together for you _won't_ work and _can't_ work using the secrets approach.
