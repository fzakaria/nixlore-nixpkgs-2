From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] google-compute-config: Reintroduce fetch-ssh-keys
Date: Tue, 09 Feb 2021 21:29:57 +0000
Message-ID: <110784.rc573255163@nixpkgs.nixlore.dev>
In-Reply-To: <110784.rc565496030@nixpkgs.nixlore.dev>
References: <110784@nixpkgs.nixlore.dev> <110784.rc565496030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110784#discussion_r573255163
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/google-compute-config.nix b/nixos/modules/virtualisation/google-compute-config.nix
> @@ -69,6 +69,69 @@ in
>    # GC has 1460 MTU
>    networking.interfaces.eth0.mtu = 1460;
>  
> +  systemd.services.fetch-ssh-keys = {

Then NixOps itself / people making use of that feature in NixOps could set it to true, but Google really promotes using oslogin over keys in metadata: https://cloud.google.com/compute/docs/instances/access-overview#managing_user_access
