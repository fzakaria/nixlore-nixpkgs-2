From: "gloaming" <gloaming@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/polkit: Add debug option
Date: Sun, 02 Oct 2022 09:09:04 +0000
Message-ID: <194036.rc985206257@nixpkgs.nixlore.dev>
In-Reply-To: <194036.patch.a4995b6f0a98@nixpkgs.nixlore.dev>
References: <194036@nixpkgs.nixlore.dev> <194036.patch.a4995b6f0a98@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194036#discussion_r985206257
X-GitHub-Login: gloaming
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

I originally considered a "minimally invasive" version:
```nix
    systemd.services.polkit.serviceConfig = mkIf cfg.debug {
      # Upstream unit has --no-debug
      ExecStart = [ "" "${pkgs.polkit.out}/lib/polkit-1/polkitd" ];
    };
```
But if upstream were to change the ExecStart in their shipped unit, our unit would become inconsistent depending on the value of `polkit.debug`.
