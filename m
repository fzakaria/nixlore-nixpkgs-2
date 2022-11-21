From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] amazon-image: remove some legacy code, fetch ec2 metadata in stage-2
Date: Mon, 21 Nov 2022 10:09:05 +0000
Message-ID: <201676.rc1027813586@nixpkgs.nixlore.dev>
In-Reply-To: <201676.rc1025740010@nixpkgs.nixlore.dev>
References: <201676@nixpkgs.nixlore.dev> <201676.rc1025740010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201676#discussion_r1027813586
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/amazon-image.nix b/nixos/modules/virtualisation/amazon-image.nix
> @@ -87,67 +73,14 @@ in
> [...]
> -        # We need swapon in the initrd.
> -        copy_bin_and_libs ${pkgs.util-linux}/sbin/swapon
> -      '';
> +    systemd.services.fetch-ec2-metadata = {
> +      wantedBy = [ "multi-user.target" ];
> +      after = ["network-online.target"];
> +      path = [ pkgs.curl ];
> +      script = builtins.readFile ./ec2-metadata-fetcher.sh;

`script` takes bash code. `"source ${./ec2-metadata-fetcher.sh}"` could work but would be awkward/less obvious, and using `ExecStart` would require extra permission bits and (patching?) a shebang. Using `readFile` seemed like the simplest solution to me here.
