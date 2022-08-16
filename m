From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] outline: init at 0.65.2
Date: Tue, 16 Aug 2022 13:03:34 +0000
Message-ID: <161805.rc946751375@nixpkgs.nixlore.dev>
In-Reply-To: <161805.patch.9898e975af5a@nixpkgs.nixlore.dev>
References: <161805@nixpkgs.nixlore.dev> <161805.patch.9898e975af5a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161805#discussion_r946751375
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/web-apps/outline/default.nix b/pkgs/servers/web-apps/outline/default.nix
> @@ -0,0 +1,88 @@
> [...]
> +    makeWrapper ${nodejs}/bin/node $out/bin/outline-sequelize \
> +      --add-flags $out/node_modules/.bin/sequelize \
> +      --add-flags --migrations-path \
> +      --add-flags $out/build/server/migrations \
> +      --add-flags --models-path \
> +      --add-flags $out/build/server/models \
> +      --add-flags --seeders-path \
> +      --add-flags $out/build/server/models/fixtures \

```suggestion
      --add-flags $out/node_modules/.bin/sequelize \
      --add-flags --migrations-path $out/build/server/migrations \
      --add-flags --models-path $out/build/server/models \
      --add-flags --seeders-path $out/build/server/models/fixtures \
```
