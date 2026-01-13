From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/howdy: init
Date: Tue, 13 Jan 2026 15:16:27 +0000
Message-ID: <216245.rc2686870756@nixpkgs.nixlore.dev>
In-Reply-To: <216245.patch.7a3e9ef2a175@nixpkgs.nixlore.dev>
References: <216245@nixpkgs.nixlore.dev> <216245.patch.7a3e9ef2a175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216245#discussion_r2686870756
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ho/howdy/package.nix b/pkgs/by-name/ho/howdy/package.nix
> @@ -0,0 +1,174 @@
> [...]
> +      hash = "sha256-ZOb+QmWagKWtyXI0Xg00tnw8UP8uDWw7wb4Fwjy3VeE=";
> +    })
> +  ];
> +
> +  mesonFlags = concatLists [
> +    (mapAttrsToList mesonOption {
> +      config_dir = "/etc/howdy";
> +      python_path = "${py}/bin/python";

In case someone will wish to override the python_path, I'd use:

```suggestion
      python_path = "${finalAttrs.finalPackage.pythonEnv}/bin/python";
```
