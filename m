From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] services.nix-daemon: refactor into mkRemoteBuilderDesc
Date: Tue, 07 Feb 2023 17:31:09 +0000
Message-ID: <189837.rc1098986744@nixpkgs.nixlore.dev>
In-Reply-To: <189837.r1287590483@nixpkgs.nixlore.dev>
References: <189837@nixpkgs.nixlore.dev> <189837.r1287590483@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189837#discussion_r1098986744
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/nix-daemon.nix b/nixos/modules/services/misc/nix-daemon.nix
> @@ -219,126 +225,9 @@ in
> [...]
> -                If null, SSH will use its regular known-hosts file when connecting.
> -              '';
> -            };
> -          };
> -        });
> +        #
> +        # remoteBuilder.machineSubmodule;
> +        type = types.listOf types.attrs;

```suggestion
        type = types.listOf (types.submodule ./remote-builder.nix);
```
