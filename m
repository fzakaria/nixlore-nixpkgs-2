From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] influxdb2: init at v2.0.2
Date: Sat, 21 Nov 2020 14:52:26 +0000
Message-ID: <104484.rc528204573@nixpkgs.nixlore.dev>
In-Reply-To: <104484.patch.7c996889fbc9@nixpkgs.nixlore.dev>
References: <104484@nixpkgs.nixlore.dev> <104484.patch.7c996889fbc9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104484#discussion_r528204573
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/nosql/influxdb2/default.nix b/pkgs/servers/nosql/influxdb2/default.nix
> @@ -0,0 +1,125 @@
> [...]
> +    yarnLock = "${src}/ui/yarn.lock";
> +    extraBuildInputs = [ git ];
> +    configurePhase = ''
> +      cp -r $node_modules ui/node_modules
> +      rsync -r $node_modules/../deps/chronograf-ui/node_modules/ ui/node_modules
> +    '';
> +    buildPhase = ''
> +      (cd ui && yarn build:ci)

```suggestion
      pushd ui
      yarn build:ci
      popd
```
