From: "pacien" <pacien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] stalwart-mail: update package, init module, add vm test
Date: Sun, 03 Sep 2023 06:41:17 +0000
Message-ID: <253022.rc1314145534@nixpkgs.nixlore.dev>
In-Reply-To: <253022.rc1314112584@nixpkgs.nixlore.dev>
References: <253022@nixpkgs.nixlore.dev> <253022.rc1314112584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253022#discussion_r1314145534
X-GitHub-Login: pacien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/stalwart-mail.nix b/nixos/modules/services/mail/stalwart-mail.nix
> @@ -0,0 +1,104 @@
> [...]
> +        CapabilityBoundingSet = [ "CAP_NET_BIND_SERVICE" ];
> +
> +        # Hardening
> +        DeviceAllow = [ "" ];
> +        LockPersonality = true;
> +        MemoryDenyWriteExecute = true;
> +        PrivateDevices = true;
> +        PrivateUsers = false;  # incompatible with CAP_NET_BIND_SERVICe

Fixed and amended.
