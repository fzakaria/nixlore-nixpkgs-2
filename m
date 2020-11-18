From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] NixOS EC2 AMI: Support IMDSv2
Date: Wed, 18 Nov 2020 22:46:18 +0000
Message-ID: <104193.rc526474196@nixpkgs.nixlore.dev>
In-Reply-To: <104193.patch.f2cfecdec357@nixpkgs.nixlore.dev>
References: <104193@nixpkgs.nixlore.dev> <104193.patch.f2cfecdec357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104193#discussion_r526474196
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/ec2-metadata-fetcher.nix b/nixos/modules/virtualisation/ec2-metadata-fetcher.nix
> @@ -1,23 +1,58 @@
> [...]
> +    echo "(attempt $try/3) getting an EC2 instance metadata service v2 token..."
> +    IMDS_TOKEN=$(get_imds_token) && break
> +    try=$((try + 1))
> +    sleep 1
> +  done
> +
> +  if [ "x$IMDS_TOKEN" == "x" ]; then
> +    echo "failed to fetch an IMDS2v token."

Shouldn't we abort here? The token appears to be required for all further queries. Does the API server properly fallback to V1 when the token presented is invalid?

Also, just a thought while reading this, where do the logging go? Should it go to /dev/kmesg? What source will be available to the operator of the machine when the bootup fails?
