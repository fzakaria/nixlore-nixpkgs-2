From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] singularity: fix defaultPath and reflect upstream changes
Date: Sat, 18 Jun 2022 20:27:32 +0000
Message-ID: <158486.rc901012872@nixpkgs.nixlore.dev>
In-Reply-To: <158486.patch.71a89291ee06@nixpkgs.nixlore.dev>
References: <158486@nixpkgs.nixlore.dev> <158486.patch.71a89291ee06@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158486#discussion_r901012872
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/singularity.nix b/nixos/modules/programs/singularity.nix
> @@ -3,32 +3,83 @@
> [...]
> +    };
> +    projectName = mkOption {
> +      default = cfg.package.projectName;
> +      defaultText = "cfg.package.projectName";
> +      description = ''
> +        The <varname>projectName</varname> attribute of the singularity package to install.
> +        The value is retrived automatically from <varname>cfg.package</varname>,
> +        but need to specify manually when <varname>cfg.packageOverriden</varname> is manually specified.

```suggestion
        Defauls to <varname>programs.singularity.package</varname> unless <varname>programs.singularity.packageOverriden</varname> is true.
```
