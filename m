From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nix-serve: add openFirewall option
Date: Mon, 17 Jan 2022 10:21:12 +0000
Message-ID: <155295.rc785821557@nixpkgs.nixlore.dev>
In-Reply-To: <155295.patch.ecda6429f2da@nixpkgs.nixlore.dev>
References: <155295@nixpkgs.nixlore.dev> <155295.patch.ecda6429f2da@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155295#discussion_r785821557
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/nix-serve.nix b/nixos/modules/services/networking/nix-serve.nix
> @@ -26,6 +26,12 @@ in
>          '';
>        };
>  
> +      openFirewall = mkOption {
> +        type = types.bool;
> +        default = true;

this should be false. [modules should not open ports in the firewall](https://nixos.org/manual/nixpkgs/stable/#reviewing-contributions-new-modules) unless explicitly requested, the only exception being [sshd](https://github.com/NixOS/nixpkgs/pull/75454#issuecomment-564573908).
