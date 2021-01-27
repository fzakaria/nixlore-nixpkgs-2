From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] google-compute-config: Reintroduce fetch-ssh-keys
Date: Wed, 27 Jan 2021 17:27:26 +0000
Message-ID: <110784.rc565496030@nixpkgs.nixlore.dev>
In-Reply-To: <110784.patch.95f96de78ed4@nixpkgs.nixlore.dev>
References: <110784@nixpkgs.nixlore.dev> <110784.patch.95f96de78ed4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110784#discussion_r565496030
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

This should probably be moved into a module (like oslogin is), so it can be reused from people using something else than `google-compute-config.nix` as a base configuration.

We might also want to make it configurable whether we want to only download host keys or also ssh authorized keys.
