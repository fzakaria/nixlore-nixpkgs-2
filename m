From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] NixOS EC2 AMI: Support IMDSv2
Date: Thu, 19 Nov 2020 18:53:11 +0000
Message-ID: <104193.rc527121852@nixpkgs.nixlore.dev>
In-Reply-To: <104193.patch.f2cfecdec357@nixpkgs.nixlore.dev>
References: <104193@nixpkgs.nixlore.dev> <104193.patch.f2cfecdec357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104193#discussion_r527121852
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/ec2-metadata-fetcher.nix b/nixos/modules/virtualisation/ec2-metadata-fetcher.nix
> @@ -1,23 +1,79 @@
> [...]
> +      -H "X-aws-ec2-metadata-token-ttl-seconds: 600" \
> +      http://169.254.169.254/latest/api/token
> +  }
> +
> +  preflight_imds_token() {
> +    # retry-delay of 1 selected to give the system a second to get going,
> +    # but not add a lot to the bootup time
> +    ${curl}/bin/curl \

At this point we might consider setting `PATH=${curl}/bin:$PATH` or something. This will safe use ~100 bytes or so ;-)
