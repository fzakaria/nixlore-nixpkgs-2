From: "rhysmdnz" <rhysmdnz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Microsoft Intune
Date: Mon, 01 May 2023 12:27:04 +0000
Message-ID: <221628.rc1181543880@nixpkgs.nixlore.dev>
In-Reply-To: <221628.rc1176201364@nixpkgs.nixlore.dev>
References: <221628@nixpkgs.nixlore.dev> <221628.rc1176201364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221628#discussion_r1181543880
X-GitHub-Login: rhysmdnz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/intune.nix b/nixos/modules/services/security/intune.nix
> @@ -0,0 +1,51 @@
> [...]
> +
> +    users.groups.microsoft-identity-broker = { };
> +    environment.systemPackages = [ pkgs.microsoft-identity-broker pkgs.intune-portal ];
> +    systemd.packages = [ pkgs.microsoft-identity-broker ];
> +    systemd.services.microsoft-identity-device-broker.enable = true;
> +    systemd.user.services.microsoft-identity-broker.enable = true;
> +    systemd.tmpfiles.packages = [ pkgs.intune-portal ];
> +    # Only really want the wants file set, but haven't been able to figure out how to do what without setting the whole thing here

This was I think supposed to be a comment about the timer below, but I'm not sure at all what it says at this point. Removed the timer as the one that ships from upstream should just work.
