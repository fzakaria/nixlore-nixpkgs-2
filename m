From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/gitea: update service configuration
Date: Wed, 05 Aug 2020 08:10:13 +0000
Message-ID: <94291.rc465550727@nixpkgs.nixlore.dev>
In-Reply-To: <94291.patch.31ce2636a421@nixpkgs.nixlore.dev>
References: <94291@nixpkgs.nixlore.dev> <94291.patch.31ce2636a421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94291#discussion_r465550727
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/gitea.nix b/nixos/modules/services/misc/gitea.nix
> @@ -162,6 +162,44 @@ in
> [...]
> +
> +        clonePort = mkOption {
> +          type = types.int;
> +          default = 22;
> +          example = 2222;
> +          description = ''
> +            SSH port displayed in clone URL.
> +            The option is required to configure a service that is behind NAT.

```suggestion
            The option is required to configure a service when the external visible port differs from the local listening port i.e. if port forwarding is used.
```
