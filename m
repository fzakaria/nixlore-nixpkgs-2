From: "limeytexan" <limeytexan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/multipath: add module for multipath-tools package
Date: Wed, 06 Oct 2021 15:20:15 +0000
Message-ID: <139833.rc723388795@nixpkgs.nixlore.dev>
In-Reply-To: <139833.rc721621598@nixpkgs.nixlore.dev>
References: <139833@nixpkgs.nixlore.dev> <139833.rc721621598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139833#discussion_r723388795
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

Thanks for this. I think it would be fair to say this:

* _if_ multipath is required in stage-1 (i.e. for mounting `/` or `/nix`) then `/etc/multipath` will need to appear in the initrd - it won't work any other way
* otherwise if multipath is not required in stage-1 then there's no reason to embed `/etc/multipath` secrets in the initrd

With that, should we create a module `stage1Enable` boolean or similar, and then base the multipath invocations and `boot.initrd.secrets` additions based on the value of that variable? Also, to your point about the possibility of keeping secrets elsewhere, perhaps we solve that by creating a module `wwidsPath` variable or similar that defaults to `/etc/multipath/wwids`?

I'm just looking to make it easy to use the module, and I would think that setting `stage1Enable = true` would be easier in the default case than having to parse (or write!) documentation about the requirement to modify `boot.initrd.secrets` in certain circumstances.
