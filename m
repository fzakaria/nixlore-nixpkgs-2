From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] funkwhale: init at 1.2.1
Date: Wed, 17 Aug 2022 09:43:56 +0000
Message-ID: <152160.rc947697221@nixpkgs.nixlore.dev>
In-Reply-To: <152160.patch.1bddc1d80050@nixpkgs.nixlore.dev>
References: <152160@nixpkgs.nixlore.dev> <152160.patch.1bddc1d80050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152160#discussion_r947697221
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/web-apps/funkwhale/default.nix b/pkgs/servers/web-apps/funkwhale/default.nix
> @@ -0,0 +1,213 @@
> [...]
> +  installPhase = ''
> +    mkdir -p $out/lib
> +    cp -r $src/api $out/lib/funkwhale
> +
> +    chmod +x $out/lib/funkwhale/manage.py
> +    makeWrapper $out/lib/funkwhale/manage.py $out/bin/funkwhale \
> +      --prefix PYTHONPATH : "$PYTHONPATH" \
> +      --prefix PATH : "${path}"

```suggestion
      --prefix PATH : "${lib.makeBinPath [ ffmpeg ]}"
```
