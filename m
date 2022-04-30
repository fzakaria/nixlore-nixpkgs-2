From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] whoogle-search: create new package
Date: Sat, 30 Apr 2022 11:48:48 +0000
Message-ID: <167249.rc862347206@nixpkgs.nixlore.dev>
In-Reply-To: <167249.patch.6faf0f3b6598@nixpkgs.nixlore.dev>
References: <167249@nixpkgs.nixlore.dev> <167249.patch.6faf0f3b6598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167249#discussion_r862347206
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/whoogle-search.nix b/nixos/modules/services/networking/whoogle-search.nix
> @@ -0,0 +1,124 @@
> [...]
> +      };
> +
> +      dataDir = mkOption {
> +        type = types.path;
> +        default = stateDir;
> +        description = ''
> +          The directory where whoogle-search will create session files.
> +        '';

```suggestion
        description = ''
          The directory where whoogle-search will create session files.
          If left as the default value this directory will automatically be created before whoogle-search starts, otherwise the sysadmin is responsible for ensuring the directory exists with appropriate ownership and permissions.
        '';
```

See my comment below in the `preStart` script for explanation.
