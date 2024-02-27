From: "jnsgruk" <jnsgruk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] Keyoxide web
Date: Tue, 27 Feb 2024 10:50:27 +0000
Message-ID: <200941.rc1504031338@nixpkgs.nixlore.dev>
In-Reply-To: <200941.patch.d17d3cf1dd21@nixpkgs.nixlore.dev>
References: <200941@nixpkgs.nixlore.dev> <200941.patch.d17d3cf1dd21@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200941#discussion_r1504031338
X-GitHub-Login: jnsgruk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/keyoxide-web.nix b/nixos/modules/services/web-apps/keyoxide-web.nix
> @@ -0,0 +1,139 @@
> [...]
> +      requires = [ "networking.target" ];
> +
> +      environment = {
> +        PORT = toString cfg.port;
> +        DOMAIN = cfg.domain;
> +        ONION_URL = cfg.onionUrl;
> +        PROXY_HOSTNAME = cfg.proxyHostname;
> +        KX_HIGHLIGHTS_1_NAME = cfg.profileOne.name;

```suggestion
        KX_HIGHLIGHTS_1_NAME = lib.mkIf (cfg.profileOne.name != "") cfg.profileOne.name;
```

Should these environment variables just be omitted if no config is set for these items?
