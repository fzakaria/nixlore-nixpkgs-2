From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] NixOS EC2 AMI: Support IMDSv2
Date: Thu, 19 Nov 2020 18:59:53 +0000
Message-ID: <104193.rc527125941@nixpkgs.nixlore.dev>
In-Reply-To: <104193.rc527118041@nixpkgs.nixlore.dev>
References: <104193@nixpkgs.nixlore.dev> <104193.rc527118041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104193#discussion_r527125941
X-GitHub-Login: grahamc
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

"minutes" was a mistake on my part. I updated it to say "moments". I too hope we don't need more, it is already growing to the limits of comfort. I think once we get evidence of a working token, we're good to go, but I'm happy to be shown wrong.
