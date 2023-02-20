From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sing-geoip: init at 20230112
Date: Mon, 20 Feb 2023 13:40:23 +0000
Message-ID: <217181.rc1111974403@nixpkgs.nixlore.dev>
In-Reply-To: <217181.patch.560c3389f4fe@nixpkgs.nixlore.dev>
References: <217181@nixpkgs.nixlore.dev> <217181.patch.560c3389f4fe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217181#discussion_r1111974403
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/misc/sing-geoip/default.nix b/pkgs/data/misc/sing-geoip/default.nix
> @@ -0,0 +1,60 @@
> [...]
> +  installPhase = ''
> +    runHook preInstall
> +    install -Dm644 geoip.db $out/share/sing-box/geoip.db
> +    install -Dm644 geoip-cn.db $out/share/sing-box/geoip-cn.db
> +    runHook postInstall
> +  '';
> +
> +  passthru.generator = generator;

```suggestion
  passthru = { inherit generator; };
```
