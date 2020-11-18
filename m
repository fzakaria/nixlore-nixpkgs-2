From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] NixOS EC2 AMI: Support IMDSv2
Date: Wed, 18 Nov 2020 23:48:45 +0000
Message-ID: <104193.rc526498409@nixpkgs.nixlore.dev>
In-Reply-To: <104193.rc526476309@nixpkgs.nixlore.dev>
References: <104193@nixpkgs.nixlore.dev> <104193.rc526476309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104193#discussion_r526498409
X-GitHub-Login: grahamc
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

Instead of keeping the existing connect-timeout of 30s (woof) I'd rather extend the retry loop to be like 30 tries or something. But also I feel comfortable that the current configuration is good (or I wouldn't have PR'd it :sweat_smile: )
