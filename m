From: "SebTM" <SebTM@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/polkit: Add debug option
Date: Wed, 12 Oct 2022 10:21:35 +0000
Message-ID: <194036.rc993275742@nixpkgs.nixlore.dev>
In-Reply-To: <194036.rc985206257@nixpkgs.nixlore.dev>
References: <194036@nixpkgs.nixlore.dev> <194036.rc985206257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194036#discussion_r993275742
X-GitHub-Login: SebTM
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/polkit.nix b/nixos/modules/security/polkit.nix
> @@ -58,6 +61,11 @@ in
>  
>      systemd.packages = [ pkgs.polkit.out ];
>  
> +    systemd.services.polkit.serviceConfig.ExecStart = [
> +      ""
> +      "${pkgs.polkit.out}/lib/polkit-1/polkitd ${optionalString (!cfg.debug) "--no-debug"}"
> +    ];

I would say it's because there is only a "--no-debug" option and we have a debug option in the module so we have to invert the value of debug to determinate if we need "--no-debug". It's working locally tested if true debug messages show up in log, if false they don't (default currently).
