From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] logrotate: update to freeform
Date: Mon, 14 Mar 2022 23:39:44 +0000
Message-ID: <162063.rc826464070@nixpkgs.nixlore.dev>
In-Reply-To: <162063.patch.e92c05349c60@nixpkgs.nixlore.dev>
References: <162063@nixpkgs.nixlore.dev> <162063.patch.e92c05349c60@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162063#discussion_r826464070
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/azure-agent.nix b/nixos/modules/virtualisation/azure-agent.nix
> @@ -146,15 +146,11 @@ in
> [...]
> -            monthly
> -            rotate 6
> -            notifempty
> -            missingok
> -        }
> -      '';
> +      settings."/var/log/waagent.log" = {
> +        compress = true;

could this be a default?
