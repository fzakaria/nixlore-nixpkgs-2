From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] NixOS EC2 AMI: Support IMDSv2
Date: Tue, 28 May 2024 12:26:10 +0000
Message-ID: <104193.rc1617155106@nixpkgs.nixlore.dev>
In-Reply-To: <104193.rc527118041@nixpkgs.nixlore.dev>
References: <104193@nixpkgs.nixlore.dev> <104193.rc527118041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104193#discussion_r1617155106
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/ec2-metadata-fetcher.nix b/nixos/modules/virtualisation/ec2-metadata-fetcher.nix
> @@ -1,23 +1,79 @@
> [...]
> +
> +  try=1
> +  while [ $try -le 10 ]; do
> +    echo "(attempt $try/10) validating the EC2 instance metadata service v2 token..."
> +    preflight_imds_token && break
> +    try=$((try + 1))
> +    sleep 1
> +  done

My gut feeling is that when this used to run in initrd, it would sometimes run before DHCP lease was given out and that's why the retries were needed. But it's not needed now anymore
