From: "endgame" <endgame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] NixOS EC2 AMI: Support IMDSv2
Date: Thu, 19 Nov 2020 19:51:52 +0000
Message-ID: <104193.rc527157125@nixpkgs.nixlore.dev>
In-Reply-To: <104193.patch.21339b41bf60@nixpkgs.nixlore.dev>
References: <104193@nixpkgs.nixlore.dev> <104193.patch.21339b41bf60@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104193#discussion_r527157125
X-GitHub-Login: endgame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/openstack-metadata-fetcher.nix b/nixos/modules/virtualisation/openstack-metadata-fetcher.nix
> @@ -0,0 +1,23 @@
> [...]
> +  fi
> +
> +  if ! [ -e "$metaDir/hostname" ]; then
> +    wget ${wgetExtraOptions} -O "$metaDir/hostname" http://169.254.169.254/1.0/meta-data/hostname
> +  fi
> +
> +  if ! [ -e "$metaDir/public-keys-0-openssh-key" ]; then
> +    wget ${wgetExtraOptions} -O "$metaDir/public-keys-0-openssh-key" http://169.254.169.254/1.0/meta-data/public-keys/0/openssh-key

Can you please start using `http://169.254.169.254/2009-04-04` and download the public IPv4 address? This is a version that openstack and ec2 both support (I checked the docs), and supports the `http://169.254.169.254/2009-04-04/public-ipv4` endpoint which i need for some other stuff.
