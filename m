From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] getdns, stubby: update 1.6.0 -> 1.7.0, 0.3.0 -> 0.4.0
Date: Mon, 05 Jul 2021 16:20:44 +0000
Message-ID: <124783.rc664037849@nixpkgs.nixlore.dev>
In-Reply-To: <124783.patch.8c40cf8e3de8@nixpkgs.nixlore.dev>
References: <124783@nixpkgs.nixlore.dev> <124783.patch.8c40cf8e3de8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124783#discussion_r664037849
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/getdns/default.nix b/pkgs/development/libraries/getdns/default.nix
> @@ -1,37 +1,83 @@
> [...]
> +
> +    buildInputs = [ doxygen getdns openssl systemd ]
> +      ++ lib.optionals stdenv.isDarwin [ darwin.Security ];
> +
> +    postInstall = ''
> +      yq \
> +        < $NIX_BUILD_TOP/$sourceRoot/stubby.yml.example \
> +        > $stubbyExampleJson

```suggestion
      yq < stubby.yml.example > $stubbyExampleJson
```
