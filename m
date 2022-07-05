From: "moni-dz" <moni-dz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] discord-development: init at {0.0.202,0.0.8759}
Date: Tue, 05 Jul 2022 18:28:54 +0000
Message-ID: <179212.rc914086385@nixpkgs.nixlore.dev>
In-Reply-To: <179212.patch.204ab891a534@nixpkgs.nixlore.dev>
References: <179212@nixpkgs.nixlore.dev> <179212.patch.204ab891a534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179212#discussion_r914086385
X-GitHub-Login: moni-dz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -35363,6 +35363,10 @@ with pkgs;
>      branch = "canary";
>    };
>  
> +  discord-development = callPackage ../applications/networking/instant-messengers/discord {
> +    branch = "development";
> +  };
> +

```suggestion
  discord-development = import ../applications/networking/instant-messengers/discord {
    inherit lib stdenv;
    inherit (pkgs) callPackage fetchurl;
    branch = "development";
  };

```

This is an oversight caused by 64938ed, using `callPackage` here isn't necessary since internally it calls `callPackage` already and it breaks overriding, see #179906
