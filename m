From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/kubo: make the configuration options idempotent
Date: Wed, 09 Nov 2022 11:44:07 +0000
Message-ID: <199731.rc1017829686@nixpkgs.nixlore.dev>
In-Reply-To: <199731.patch.78f357f134f2@nixpkgs.nixlore.dev>
References: <199731@nixpkgs.nixlore.dev> <199731.patch.78f357f134f2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199731#discussion_r1017829686
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/network-filesystems/kubo.nix b/nixos/modules/services/network-filesystems/kubo.nix
> @@ -5,6 +5,27 @@ let
> [...]
> +    nativeBuildInputs = [ cfg.package ];
> +  } ''
> +    export IPFS_PATH="$TMPDIR"
> +    ipfs init --empty-repo --profile=${profile}
> +    ipfs --offline config show > "$out"
> +  '';
> +
> +  rawDefaultConfig = (builtins.fromJSON (builtins.readFile rawDefaultConfigFile));

```suggestion
  rawDefaultConfig = lib.fromJSON rawDefaultConfigFile;
```
