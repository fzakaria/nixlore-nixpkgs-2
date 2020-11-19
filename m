From: "endgame" <endgame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] NixOS EC2 AMI: Support IMDSv2
Date: Thu, 19 Nov 2020 19:55:06 +0000
Message-ID: <104193.rc527159019@nixpkgs.nixlore.dev>
In-Reply-To: <104193.patch.21339b41bf60@nixpkgs.nixlore.dev>
References: <104193@nixpkgs.nixlore.dev> <104193.patch.21339b41bf60@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104193#discussion_r527159019
X-GitHub-Login: endgame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/openstack-metadata-fetcher.nix b/nixos/modules/virtualisation/openstack-metadata-fetcher.nix
> @@ -0,0 +1,23 @@
> [...]
> +
> +  echo "getting EC2 instance metadata..."
> +
> +  if ! [ -e "$metaDir/ami-manifest-path" ]; then
> +    wget ${wgetExtraOptions} -O "$metaDir/ami-manifest-path" http://169.254.169.254/1.0/meta-data/ami-manifest-path
> +  fi
> +
> +  if ! [ -e "$metaDir/user-data" ]; then

For both ec2 and openstack, I think these calls should not be guarded, and that it is correct to unconditionally replace fetched files. It might even be correct to clear the contents of `metaDir` on boot and re-fetch everything.

Example: currently, I can stop an EC2 instance in the management console, change its user data, and reboot. Then the updated user data is not applied. I think it's also possible to change image key pairs, and if I change the machine's subnet to start or stop assigning public IP addresses, then those files could appear or disappear.
