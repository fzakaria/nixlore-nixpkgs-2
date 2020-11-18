From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] NixOS EC2 AMI: Support IMDSv2
Date: Wed, 18 Nov 2020 22:50:56 +0000
Message-ID: <104193.rc526476309@nixpkgs.nixlore.dev>
In-Reply-To: <104193.patch.f2cfecdec357@nixpkgs.nixlore.dev>
References: <104193@nixpkgs.nixlore.dev> <104193.patch.f2cfecdec357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104193#discussion_r526476309
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/ec2-metadata-fetcher.nix b/nixos/modules/virtualisation/ec2-metadata-fetcher.nix
> @@ -1,23 +1,58 @@
> [...]
>  
> +  get_imds_token() {
> +    # retry-delay of 1 selected to give the system a second to get going,
> +    # but not add a lot to the bootup time
> +    ${curl}/bin/curl \
> +      -v \
> +      --retry 3 \
> +      --retry-delay 1 \

Any reason you aren't sticking with the standard backoff algorithm here? Are you afraid it will take too long?
