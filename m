From: "talyz" <talyz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] google-compute-config: Reintroduce fetch-ssh-keys
Date: Tue, 16 Feb 2021 18:53:11 +0000
Message-ID: <110784.rc577059980@nixpkgs.nixlore.dev>
In-Reply-To: <110784.rc575815188@nixpkgs.nixlore.dev>
References: <110784@nixpkgs.nixlore.dev> <110784.rc575815188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110784#discussion_r577059980
X-GitHub-Login: talyz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/google-compute-config.nix b/nixos/modules/virtualisation/google-compute-config.nix
> @@ -69,6 +69,30 @@ in
>    # GC has 1460 MTU
>    networking.interfaces.eth0.mtu = 1460;
>  
> +  systemd.services.fetch-nixops-ssh-keys = {

I was going by https://cloud.google.com/compute/docs/storing-retrieving-metadata#default which lists the default attribute for SSH keys as `ssh-keys` instead of `sshKeys`, but maybe both are used to varying degrees :shrug: I'll rename the service and add a comment.
