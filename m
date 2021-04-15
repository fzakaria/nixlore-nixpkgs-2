From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Add podgrab package and module
Date: Thu, 15 Apr 2021 00:03:32 +0000
Message-ID: <119443.rc613660866@nixpkgs.nixlore.dev>
In-Reply-To: <119443.patch.f1b36d19fda8@nixpkgs.nixlore.dev>
References: <119443@nixpkgs.nixlore.dev> <119443.patch.f1b36d19fda8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119443#discussion_r613660866
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/podgrab.nix b/nixos/modules/services/misc/podgrab.nix
> @@ -0,0 +1,50 @@
> [...]
> +        ln -s ${pkgs.podgrab}/share/{client,webassets} /var/lib/podgrab/
> +      '';
> +      serviceConfig = {
> +        DynamicUser = true;
> +        Environment = [
> +          "GIN_MODE=release"
> +          "PORT=${toString cfg.port}"
> +        ];

```
systemd.services.podgrab.environment = {
  GIN_MODE = "release";
  PORT = cfg.port;
};
```

The above would be better.
