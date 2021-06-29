From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] discord: fix updater script
Date: Tue, 29 Jun 2021 23:44:48 +0000
Message-ID: <128633.rc661034398@nixpkgs.nixlore.dev>
In-Reply-To: <128633.patch.1f62e37efbf9@nixpkgs.nixlore.dev>
References: <128633@nixpkgs.nixlore.dev> <128633.patch.1f62e37efbf9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128633#discussion_r661034398
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/discord/base.nix b/pkgs/applications/networking/instant-messengers/discord/base.nix
> @@ -71,7 +72,14 @@ in stdenv.mkDerivation rec {
>      mimeType = "x-scheme-handler/discord";
>    };
>  
> -  passthru.updateScript = ./update-discord.sh;
> +  passthru.updateScript = writeScript "discord-update-script" ''
> +    #!${stdenv.shell}
> +    set -o errexit;

```suggestion
    set -eou pipefail;
```
