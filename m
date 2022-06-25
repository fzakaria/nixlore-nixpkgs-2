From: "ckiee" <ckiee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jinja2-cli: init at 0.8.2
Date: Sat, 25 Jun 2022 12:31:24 +0000
Message-ID: <178911.rc906676373@nixpkgs.nixlore.dev>
In-Reply-To: <178911.patch.dbb80c6a8edc@nixpkgs.nixlore.dev>
References: <178911@nixpkgs.nixlore.dev> <178911.patch.dbb80c6a8edc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178911#discussion_r906676373
X-GitHub-Login: ckiee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -15620,6 +15620,8 @@ with pkgs;
>      jdk = jdk8; # TODO: remove override https://github.com/NixOS/nixpkgs/pull/89731
>    };
>  
> +  jinja2-cli = callPackage ../development/tools/jinja2-cli { };

```suggestion
  jinja2-cli = callPackage ../development/tools/jinja2-cli {
    inherit (python3Packages) python3Packages fetchPypi jinja2 pyyaml toml xmltodict;
  };
```
(Also change the parts that use `python3Packages`)
