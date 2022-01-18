From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] dnsdist: 1.5.2 -> 1.7.0
Date: Tue, 18 Jan 2022 22:57:18 +0000
Message-ID: <125474.rc787216944@nixpkgs.nixlore.dev>
In-Reply-To: <125474.patch.612ad7776a4d@nixpkgs.nixlore.dev>
References: <125474@nixpkgs.nixlore.dev> <125474.patch.612ad7776a4d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125474#discussion_r787216944
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/dnsdist.nix b/nixos/tests/dnsdist.nix
> @@ -0,0 +1,48 @@
> [...]
> +        enable = true;
> +        listenPort = 5353;
> +        extraConfig = ''
> +          newServer({address="127.0.0.1:53", name="local-bind"})
> +        '';
> +      };
> +
> +      environment.systemPackages = with pkgs; [ dnsutils ];

```suggestion
      environment.systemPackages = with pkgs; [ dig ];
```
