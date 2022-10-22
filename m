From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] Xray package, mostly a copy of v2ray, but with better UDP support
Date: Sat, 22 Oct 2022 14:24:39 +0000
Message-ID: <197072.rc1002494324@nixpkgs.nixlore.dev>
In-Reply-To: <197072.r1152003228@nixpkgs.nixlore.dev>
References: <197072@nixpkgs.nixlore.dev> <197072.r1152003228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197072#discussion_r1002494324
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/xray.nix b/nixos/modules/services/networking/xray.nix
> @@ -0,0 +1,95 @@
> [...]
> +
> +          See <https://www.v2fly.org/en_US/config/overview.html>.
> +        '';
> +      };
> +
> +      config = mkOption {
> +        type = types.nullOr (types.attrsOf types.unspecified);
> +        default = null;

```suggestion
        type = (pkgs.formats.json {}).type;
        default = {};
```
