From: "AmineChikhaoui" <AmineChikhaoui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] google-compute-config: Reintroduce fetch-ssh-keys
Date: Sun, 14 Feb 2021 04:18:56 +0000
Message-ID: <110784.rc575750621@nixpkgs.nixlore.dev>
In-Reply-To: <110784.rc565496030@nixpkgs.nixlore.dev>
References: <110784@nixpkgs.nixlore.dev> <110784.rc565496030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110784#discussion_r575750621
X-GitHub-Login: AmineChikhaoui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/google-compute-config.nix b/nixos/modules/virtualisation/google-compute-config.nix
> @@ -69,6 +69,69 @@ in
>    # GC has 1460 MTU
>    networking.interfaces.eth0.mtu = 1460;
>  
> +  systemd.services.fetch-ssh-keys = {

In EC2 there is no difference, there is a single image and it does handle authorized_keys/host keys (https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/virtualisation/ec2-data.nix#L51), I think we just need to do the same here to make things simple.
