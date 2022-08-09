From: "veehaitch" <veehaitch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/aesmd: add qcnl config
Date: Tue, 09 Aug 2022 07:52:53 +0000
Message-ID: <181347.rc941017711@nixpkgs.nixlore.dev>
In-Reply-To: <181347.patch.a7fab34279f4@nixpkgs.nixlore.dev>
References: <181347@nixpkgs.nixlore.dev> <181347.patch.a7fab34279f4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181347#discussion_r941017711
X-GitHub-Login: veehaitch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/aesmd.nix b/nixos/modules/services/security/aesmd.nix
> @@ -18,50 +18,155 @@ let
>    );
>  in
>  {
> +  imports = [
> +    (mkRenamedOptionModule [ "services" "aesmd" "configuration" "debug" ]        [ "services" "aesmd" "debug" ])
> +    (mkRenamedOptionModule [ "services" "aesmd" "configuration" "whitelistUrl" ] [ "services" "aesmd" "whitelistUrl" ])
> +    (mkRenamedOptionModule [ "services" "aesmd" "configuration" "proxy" ]        [ "services" "aesmd" "proxy" ])
> +    (mkRenamedOptionModule [ "services" "aesmd" "configuration" "proxyType" ]    [ "services" "aesmd" "proxyType" ])

```suggestion
    (mkRenamedOptionModule [ "services" "aesmd" "settings" "debug" ]        [ "services" "aesmd" "debug" ])
    (mkRenamedOptionModule [ "services" "aesmd" "settings" "whitelistUrl" ] [ "services" "aesmd" "whitelistUrl" ])
    (mkRenamedOptionModule [ "services" "aesmd" "settings" "proxy" ]        [ "services" "aesmd" "proxy" ])
    (mkRenamedOptionModule [ "services" "aesmd" "settings" "proxyType" ]    [ "services" "aesmd" "proxyType" ])
```
