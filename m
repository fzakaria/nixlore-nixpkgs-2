From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] NixOS EC2 AMI: Support IMDSv2
Date: Thu, 19 Nov 2020 18:54:58 +0000
Message-ID: <104193.rc527122955@nixpkgs.nixlore.dev>
In-Reply-To: <104193.rc527118041@nixpkgs.nixlore.dev>
References: <104193@nixpkgs.nixlore.dev> <104193.rc527118041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104193#discussion_r527122955
X-GitHub-Login: andir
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

I hope we do not need more of these fallbacks.. It will soon escape the scope of where a shell script appears to be the right thing to me.

The commit message indicates it can take minutes for the metadata service to respond properly. Yet we are only waiting for to 30s for a response. Is that a trade-off between slow boot / unusable machines?

I wonder if the metadata service might also fail to hand out the "current" token during startup. Since we are already retrieving the instance-id should be validate something?
