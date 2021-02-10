From: "talyz" <talyz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] google-compute-config: Reintroduce fetch-ssh-keys
Date: Wed, 10 Feb 2021 17:29:58 +0000
Message-ID: <110784.rc573929657@nixpkgs.nixlore.dev>
In-Reply-To: <110784.rc565496030@nixpkgs.nixlore.dev>
References: <110784@nixpkgs.nixlore.dev> <110784.rc565496030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110784#discussion_r573929657
X-GitHub-Login: talyz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/google-compute-config.nix b/nixos/modules/virtualisation/google-compute-config.nix
> @@ -69,6 +69,69 @@ in
>    # GC has 1460 MTU
>    networking.interfaces.eth0.mtu = 1460;
>  
> +  systemd.services.fetch-ssh-keys = {

Yeah, my initial idea was that this would only be temporarily reintroduced and that we would move to oslogin when that's supported by the plugin, but since this will likely still be needed for host keys, maybe it should be cleaned up a bit. I'll look into making it a separate module instead.
