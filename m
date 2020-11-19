From: "endgame" <endgame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] NixOS EC2 AMI: Support IMDSv2
Date: Thu, 19 Nov 2020 20:10:59 +0000
Message-ID: <104193.rc527167560@nixpkgs.nixlore.dev>
In-Reply-To: <104193.patch.f2cfecdec357@nixpkgs.nixlore.dev>
References: <104193@nixpkgs.nixlore.dev> <104193.patch.f2cfecdec357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104193#discussion_r527167560
X-GitHub-Login: endgame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/ec2-metadata-fetcher.nix b/nixos/modules/virtualisation/ec2-metadata-fetcher.nix
> @@ -1,23 +1,79 @@
> -{ targetRoot, wgetExtraOptions }:
> +{ curl, targetRoot, wgetExtraOptions }:
> +# Note: be very cautious about dependencies, each dependency grows
> +# the closure of the initrd. Ideally we would not even require curl,
> +# but there is no reasonable way to send an HTTP PUT request without

This might not be "reasonable", but you can construct a PUT with busybox `nc`:
```
echo -ne 'PUT /latest/api/token HTTP/1.1\r\nHost: 169.254.169.254\r\nX-aws-ec2-metadata-token-ttl-seconds: 60\r\n\r\n' | nc 169.254.169.254 80 | tail -n 1
```
