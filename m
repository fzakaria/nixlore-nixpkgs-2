From: "ElXreno" <ElXreno@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/minidlna: convert to structural settings
Date: Sat, 24 Jul 2021 15:53:26 +0000
Message-ID: <131261.rc676014849@nixpkgs.nixlore.dev>
In-Reply-To: <131261.patch.7113eb557455@nixpkgs.nixlore.dev>
References: <131261@nixpkgs.nixlore.dev> <131261.patch.7113eb557455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131261#discussion_r676014849
X-GitHub-Login: ElXreno
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/minidlna.nix b/nixos/modules/services/networking/minidlna.nix
> @@ -108,6 +108,29 @@ in
> [...]
> +          to use SSDP discovery. Furthermore setting announce interval
> +          to 90000 may be a solution if you are experiencing disconnects
> +          with certain clients.
> +        '';
> +    };
> +
> +    services.minidlna.inotify = mkOption {
> +      type = types.str;

You can use enum for available values instead of str:
```nix
{
  type = types.enum [ "yes" "no" ];
}
```
