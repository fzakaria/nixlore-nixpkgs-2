From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/nix-channel: only try to remove the nix-channel binary if it exists
Date: Sun, 23 Jul 2023 22:33:04 +0000
Message-ID: <245038.rc1271569501@nixpkgs.nixlore.dev>
In-Reply-To: <245038.patch.b825f65c9010@nixpkgs.nixlore.dev>
References: <245038@nixpkgs.nixlore.dev> <245038.patch.b825f65c9010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245038#discussion_r1271569501
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/nix-channel.nix b/nixos/modules/config/nix-channel.nix
> @@ -86,7 +86,9 @@ in
>        '';
>  
>      environment.extraSetup = mkIf (!cfg.channel.enable) ''
> -      rm $out/bin/nix-channel
> +      if [ -f "$out/bin/nix-channel" ]; then
> +        rm $out/bin/nix-channel
> +      fi

```suggestion
      rm -f $out/bin/nix-channel
```
