From: "rhysmdnz" <rhysmdnz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Microsoft Intune
Date: Mon, 01 May 2023 12:25:44 +0000
Message-ID: <221628.rc1181543293@nixpkgs.nixlore.dev>
In-Reply-To: <221628.rc1176200733@nixpkgs.nixlore.dev>
References: <221628@nixpkgs.nixlore.dev> <221628.rc1176200733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221628#discussion_r1181543293
X-GitHub-Login: rhysmdnz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/intune.nix b/nixos/modules/services/security/intune.nix
> @@ -0,0 +1,51 @@
> [...]
> +      group = "microsoft-identity-broker";
> +      isSystemUser = true;
> +    };
> +
> +    users.groups.microsoft-identity-broker = { };
> +    environment.systemPackages = [ pkgs.microsoft-identity-broker pkgs.intune-portal ];
> +    systemd.packages = [ pkgs.microsoft-identity-broker ];
> +    systemd.services.microsoft-identity-device-broker.enable = true;

You're right, somehow got it into my head this was needed at some point. but the services are started from the dbus interfaces so not necessary :)
