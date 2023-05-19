From: "nikstur" <nikstur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd-repart: enable creating root partition
Date: Fri, 19 May 2023 13:55:21 +0000
Message-ID: <232533.rc1198987926@nixpkgs.nixlore.dev>
In-Reply-To: <232533.rc1198961895@nixpkgs.nixlore.dev>
References: <232533@nixpkgs.nixlore.dev> <232533.rc1198961895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232533#discussion_r1198987926
X-GitHub-Login: nikstur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/systemd/repart.nix b/nixos/modules/system/boot/systemd/repart.nix
> @@ -119,6 +145,11 @@ in
>        additionalUpstreamSystemUnits = [
>          "systemd-repart.service"
>        ];
> +
> +      services.systemd-repart = {
> +        requires = [ "nixos-activation.service" ];
> +        after = [ "nixos-activation.service" ];
> +      };

Ok now I see how this doesn't make sense here :D
