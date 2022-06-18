From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] singularity: fix defaultPath and reflect upstream changes
Date: Sat, 18 Jun 2022 20:47:26 +0000
Message-ID: <158486.rc901014447@nixpkgs.nixlore.dev>
In-Reply-To: <158486.patch.d35f5c2695ee@nixpkgs.nixlore.dev>
References: <158486@nixpkgs.nixlore.dev> <158486.patch.d35f5c2695ee@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158486#discussion_r901014447
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -27258,7 +27258,11 @@ with pkgs;
>  
>    slack-term = callPackage ../applications/networking/instant-messengers/slack-term { };
>  
> -  singularity = callPackage ../applications/virtualization/singularity { };
> +  inherit (
> +    callPackage ../applications/virtualization/singularity/packages.nix { }
> +  ) singularity-legacy apptainer singularity-ce;

```suggestion
  callPackages ../applications/virtualization/singularity { }
    singularity-legacy apptainer singularity-ce;
```
I am not to sure about the syntax but we should use callPackages here.
