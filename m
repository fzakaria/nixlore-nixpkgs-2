From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] nixos/acme: Fixes for account creation and remove tmpfiles usage
Date: Sun, 03 Jan 2021 15:01:03 +0000
Message-ID: <106857.rc551016676@nixpkgs.nixlore.dev>
In-Reply-To: <106857.patch.514a0b6d8adf@nixpkgs.nixlore.dev>
References: <106857@nixpkgs.nixlore.dev> <106857.patch.514a0b6d8adf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106857#discussion_r551016676
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/acme.nix b/nixos/modules/security/acme.nix
> @@ -664,21 +695,25 @@ in {
> [...]
> +        accountTargets = mapAttrs' (hash: confs: let
> +          leader = "acme-${(builtins.head confs).cert}.service";
> +          dependantServices = map (conf: "acme-${conf.cert}.service") (builtins.tail confs);
> +        in nameValuePair "acme-account-${hash}" {
> +          requiredBy = dependantServices;
> +          before = dependantServices;
> +          requires = [ leader ];
> +          after = [ leader ];

The same code but with comments because it took me a loooong time to understand

```suggestion
          # first, only run the service of one single certificate with this account
          # it will create the account
          requires = [ leader ];
          after = [ leader ];
          # The other services of this account can only run afterwards.
          requiredBy = dependantServices;
          before = dependantServices;
```

Maybe requiredBy is too strong: if the leader fails for an unrelated reason, won't it prevent renewal of other certs ? Unless targets are once again special ?
