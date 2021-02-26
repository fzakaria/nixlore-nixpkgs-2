From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] infracost: init at 0.7.20
Date: Fri, 26 Feb 2021 19:46:07 +0000
Message-ID: <114402.rc583877939@nixpkgs.nixlore.dev>
In-Reply-To: <114402.patch.741e41ce898c@nixpkgs.nixlore.dev>
References: <114402@nixpkgs.nixlore.dev> <114402.patch.741e41ce898c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114402#discussion_r583877939
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -8636,6 +8638,12 @@ in
>  
>    urdfdom-headers = callPackage ../development/libraries/urdfdom-headers {};
>  
> +  urfave-cli-completion_2 = callPackage ../development/libraries/urfave-cli-completion/v2.nix {};
> +  urfave-cli-completion_1 = callPackage ../development/libraries/urfave-cli-completion/v1.nix {};
> +
> +  # urfave-cli-completion = urfave-cli-completion_2;
> +  urfave-cli-completion = callPackage ../development/libraries/urfave-cli-completion {};

```suggestion
  urfave-cli-completion_2 = callPackage ../development/libraries/urfave-cli-completion/v2.nix { };
  urfave-cli-completion_1 = callPackage ../development/libraries/urfave-cli-completion/v1.nix { };

  # urfave-cli-completion = urfave-cli-completion_2;
  urfave-cli-completion = callPackage ../development/libraries/urfave-cli-completion { };
```
