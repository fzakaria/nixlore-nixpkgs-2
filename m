From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] OpenVPN: allow passing credentials with file
Date: Sat, 02 Nov 2024 15:16:24 +0000
Message-ID: <239268.rc1826586495@nixpkgs.nixlore.dev>
In-Reply-To: <239268.patch.3fcece8b72ea@nixpkgs.nixlore.dev>
References: <239268@nixpkgs.nixlore.dev> <239268.patch.3fcece8b72ea@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239268#discussion_r1826586495
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/openvpn.nix b/nixos/modules/services/networking/openvpn.nix
> @@ -181,6 +191,12 @@ in
>              '';
>            };
>  
> +          authUserPassFile = mkOption {
> +            default = null;
> +            description = lib.mdDoc ''Specify a file path to use as `auth-user-pass ''${authUserPass}`. File will not be included in the nix store unless you specify it as a path `authUserFile = ./myauthfile`'';
> +            type = types.nullOr types.str;

We can use `types.path` as that will validate that the value is a path plausibly.

Until something like https://github.com/NixOS/nixpkgs/pull/78640 is merged, we don't really have a better option.

```suggestion
            type = types.nullOr types.path;
```
