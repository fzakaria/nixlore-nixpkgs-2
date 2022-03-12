From: "erikarvstedt" <erikarvstedt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [NixOS 21.11] nixos/mattermost: fix evaluation with Nix >= 2.6
Date: Sat, 12 Mar 2022 20:54:06 +0000
Message-ID: <163834.rc825349375@nixpkgs.nixlore.dev>
In-Reply-To: <163834.patch.e1e5358f3395@nixpkgs.nixlore.dev>
References: <163834@nixpkgs.nixlore.dev> <163834.patch.e1e5358f3395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163834#discussion_r825349375
X-GitHub-Login: erikarvstedt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/mattermost.nix b/nixos/modules/services/web-apps/mattermost.nix
> @@ -7,7 +7,12 @@ let
>    cfg = config.services.mattermost;
>  
>    defaultConfig = builtins.fromJSON (builtins.replaceStrings [ "\\u0026" ] [ "&" ]
> -    (readFile "${pkgs.mattermost}/config/config.json")
> +    # Use `unsafeDiscardStringContext` to support evaluation with Nix >= 2.6 where the
> +    # string passed to `fromJSON` is not allowed to have a context.
> +    # This is safe because `config.json` does not reference any store paths.
> +    (builtins.unsafeDiscardStringContext

Yes:
```
nix shell nixpkgs/38346f64616c3176f73ad0f20e51557ec0f3d75d#nix_2_3 -c nix eval '(builtins ? unsafeDiscardStringContext)' #=> true
```
