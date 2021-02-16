From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] google-compute-config: Reintroduce fetch-ssh-keys
Date: Tue, 16 Feb 2021 13:16:00 +0000
Message-ID: <110784.rc576813602@nixpkgs.nixlore.dev>
In-Reply-To: <110784.rc575815188@nixpkgs.nixlore.dev>
References: <110784@nixpkgs.nixlore.dev> <110784.rc575815188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110784#discussion_r576813602
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/google-compute-config.nix b/nixos/modules/virtualisation/google-compute-config.nix
> @@ -69,6 +69,30 @@ in
>    # GC has 1460 MTU
>    networking.interfaces.eth0.mtu = 1460;
>  
> +  systemd.services.fetch-nixops-ssh-keys = {

The service wouldn't fail - I think the endpoint would just return an empty list. Really, this is NixOps independent metadata ssh keys, which could also have been clicked in the console, or configured by other tools. That it's configured by NixOps too is more of an implementation detail - we should move it to a comment.
