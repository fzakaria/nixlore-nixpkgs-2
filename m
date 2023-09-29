From: "tomfitzhenry" <tomfitzhenry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] add boot.initrd.unl0kr
Date: Fri, 29 Sep 2023 06:41:35 +0000
Message-ID: <218441.rc1340953533@nixpkgs.nixlore.dev>
In-Reply-To: <218441.rc1329425913@nixpkgs.nixlore.dev>
References: <218441@nixpkgs.nixlore.dev> <218441.rc1329425913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218441#discussion_r1340953533
X-GitHub-Login: tomfitzhenry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/unl0kr.nix b/nixos/modules/system/boot/unl0kr.nix
> @@ -0,0 +1,93 @@
> [...]
> +      ];
> +      services = {
> +        unl0kr-ask-password = {
> +          description = "Forward Password Requests to unl0kr";
> +          conflicts = [
> +            "shutdown.target"
> +            "emergency.service"
> +          ];

Yes, I think so. Just to clarify, the purpose would be stop `unl0kr-ask-password.service` in the case `initrd-switch-root.target` is started, which would happen if another systemd password agent had maanged to unlock the disk?
