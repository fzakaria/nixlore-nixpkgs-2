From: "endgame" <endgame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] NixOS EC2 AMI: Support IMDSv2
Date: Thu, 19 Nov 2020 20:14:07 +0000
Message-ID: <104193.rc527169288@nixpkgs.nixlore.dev>
In-Reply-To: <104193.rc527118041@nixpkgs.nixlore.dev>
References: <104193@nixpkgs.nixlore.dev> <104193.rc527118041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104193#discussion_r527169288
X-GitHub-Login: endgame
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

@andir I'm not sure there's a "current" token:

https://aws.amazon.com/blogs/security/defense-in-depth-open-firewalls-reverse-proxies-ssrf-vulnerabilities-ec2-instance-metadata-service/ under "what's new in IMDSv2":

> The token is never stored by IMDSv2 and can never be retrieved by subsequent calls, so a session and its token are effectively destroyed when the process using the token terminates. There’s no limit on the number of requests within a single session, and there’s no limit on the number of IMDSv2 sessions.

So guess it generates some cryptographic doohickey each time you PUT?
