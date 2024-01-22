From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/quassel: refactor quassel service
Date: Mon, 22 Jan 2024 03:50:26 +0000
Message-ID: <259357.rc1461324723@nixpkgs.nixlore.dev>
In-Reply-To: <259357.patch.984d97c16f0e@nixpkgs.nixlore.dev>
References: <259357@nixpkgs.nixlore.dev> <259357.patch.984d97c16f0e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259357#discussion_r1461324723
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/quassel.nix b/nixos/modules/services/networking/quassel.nix
> @@ -6,134 +6,498 @@ let
> [...]
> +            metrics = mkOption {
> +              description = lib.mdDoc ''
> +                Export metrics in prometheus format
> +              '';
> +              default = { };
> +              type = types.submodule {
> +                options = {
> +                  enable = lib.mkEnableOption (lib.mdDoc "prometheus metrics API.");

`mkEnableOption` already appends a dot at the end.

```suggestion
                  enable = lib.mkEnableOption (lib.mdDoc "prometheus metrics API");
```
