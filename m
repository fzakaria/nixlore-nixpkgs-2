From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rmfakecloud: expose serviceDataDir option
Date: Fri, 19 Aug 2022 13:23:18 +0000
Message-ID: <187339.rc950185978@nixpkgs.nixlore.dev>
In-Reply-To: <187339.patch.a0e59fbfbe03@nixpkgs.nixlore.dev>
References: <187339@nixpkgs.nixlore.dev> <187339.patch.a0e59fbfbe03@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187339#discussion_r950185978
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/rmfakecloud.nix b/nixos/modules/services/misc/rmfakecloud.nix
> @@ -22,6 +20,14 @@ in {
>          '';
>        };
>  
> +      serviceDataDir = mkOption {
> +        type = types.path;
> +        default = "/var/lib/rmfakecloud";
> +        description = lib.mdDoc ''
> +          Directory to store rmfakecloud data at.

```suggestion
          The rmfakecloud directory used to store all data. If left as the default value
          this directory will automatically be created before the rmfakecloud server starts, otherwise
          you are responsible for ensuring the directory exists with appropriate ownership
          and permissions.
```
