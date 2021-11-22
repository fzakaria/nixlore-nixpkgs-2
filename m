From: "pasqui23" <pasqui23@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Support XDG-conformant paths for internal Nix files
Date: Mon, 22 Nov 2021 22:17:28 +0000
Message-ID: <146515.rc754676176@nixpkgs.nixlore.dev>
In-Reply-To: <146515.patch.2ff1ea6c83dd@nixpkgs.nixlore.dev>
References: <146515@nixpkgs.nixlore.dev> <146515.patch.2ff1ea6c83dd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146515#discussion_r754676176
X-GitHub-Login: pasqui23
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/nix-daemon.nix b/nixos/modules/services/misc/nix-daemon.nix
> @@ -636,7 +645,7 @@ in
>          install -m 0755 -d /nix/var/nix/{gcroots,profiles}/per-user
>  
>          # Subscribe the root user to the NixOS channel by default.
> -        if [ ! -e "/root/.nix-channels" ]; then
> +        if [ ! -e "/root/.nix-channels" ] && [ ! -e /root/.local/share/nix/channels ]; then

```suggestion
        if [ ! -e "/root/.nix-channels" ] && [ ! -e /root/.local/state/nix/channels ]; then
```
