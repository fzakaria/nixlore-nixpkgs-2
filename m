From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Update public-inbox to 1.8.0 and add systemd services
Date: Mon, 19 Apr 2021 20:14:15 +0000
Message-ID: <104457.rc616147021@nixpkgs.nixlore.dev>
In-Reply-To: <104457.patch.c646d375d3a2@nixpkgs.nixlore.dev>
References: <104457@nixpkgs.nixlore.dev> <104457.patch.c646d375d3a2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104457#discussion_r616147021
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/public-inbox.nix b/nixos/modules/services/mail/public-inbox.nix
> @@ -0,0 +1,569 @@
> [...]
> +    PrivateDevices = true;
> +    PrivateMounts = true;
> +    PrivateNetwork = mkDefault false;
> +    PrivateTmp = true;
> +    PrivateUsers = true;
> +    ProtectClock = true;
> +    ProtectControlGroups = true;
> +    ProtectHome = true;

This should be at least a `mkDefault`. I have coderepos in /home that public-inbox needs to be able to see.
