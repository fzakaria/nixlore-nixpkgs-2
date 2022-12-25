From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nix-monitored: init + nixos module
Date: Sun, 25 Dec 2022 18:59:01 +0000
Message-ID: <207108.rc1056987867@nixpkgs.nixlore.dev>
In-Reply-To: <207108.patch.b78d0ea9084f@nixpkgs.nixlore.dev>
References: <207108@nixpkgs.nixlore.dev> <207108.patch.b78d0ea9084f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207108#discussion_r1056987867
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/nix/nix-monitored/default.nix b/pkgs/tools/nix/nix-monitored/default.nix
> @@ -0,0 +1,51 @@
> [...]
> +    ${ lib.pipe nix.outputs
> +        [
> +          (builtins.map (o: ''
> +            [ -e "''$${o}" ] || ln -s ${nix.${o}} ''$${o}
> +          ''))
> +          (builtins.concatStringsSep "\n")
> +        ]
> +    }

```suggestion
    ${lib.pipe nix.outputs [
      (builtins.map (o: ''
        [ -e "''$${o}" ] || ln -s ${nix.${o}} ''$${o}
      ''))
      (builtins.concatStringsSep "\n")
    ]}
```
