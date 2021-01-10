From: "Sohalt" <Sohalt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/mpd: use credentials only if needed
Date: Sun, 10 Jan 2021 22:31:34 +0000
Message-ID: <108981.rc554632632@nixpkgs.nixlore.dev>
In-Reply-To: <108981.patch.4ce7f285080b@nixpkgs.nixlore.dev>
References: <108981@nixpkgs.nixlore.dev> <108981.patch.4ce7f285080b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108981#discussion_r554632632
X-GitHub-Login: Sohalt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/audio/mpd.nix b/nixos/modules/services/audio/mpd.nix
> @@ -40,7 +40,7 @@ let
>        }
>      ''}
>  
> -    ${credentialsPlaceholder cfg.credentials}
> +    ${lib.optionalString (cfg.credentials != []) (credentialsPlaceholder cfg.credentials)}

```suggestion
    ${optionalString (cfg.credentials != []) (credentialsPlaceholder cfg.credentials)}
```
