From: "camillemndn" <camillemndn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jellyseerr: init at 1.2.1
Date: Sat, 11 Feb 2023 18:13:26 +0000
Message-ID: <200599.rc1103674176@nixpkgs.nixlore.dev>
In-Reply-To: <200599.patch.210e34b9d83c@nixpkgs.nixlore.dev>
References: <200599@nixpkgs.nixlore.dev> <200599.patch.210e34b9d83c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200599#discussion_r1103674176
X-GitHub-Login: camillemndn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/jellyseerr/default.nix b/pkgs/servers/jellyseerr/default.nix
> @@ -0,0 +1,59 @@
> [...]
> +  doDist = false;
> +
> +  nativeBuildInputs = [
> +    nodejs
> +    makeWrapper
> +    sqlite
> +  ];
> +

```

  pkgConfig.sqlite3.postInstall = ''
    export CPPFLAGS="-I${nodejs}/include/node"
    ${nodePackages.node-pre-gyp}/bin/node-pre-gyp install --prefer-offline --build-from-source --python=${python3}/bin/python --nodedir=${nodejs}/include/node
  '';

  pkgConfig.bcrypt.postInstall = ''
    export CPPFLAGS="-I${nodejs}/include/node"
    ${nodePackages.node-pre-gyp}/bin/node-pre-gyp install --prefer-offline --build-from-source --python=${python3}/bin/python --nodedir=${nodejs}/include/node
  '';
```
