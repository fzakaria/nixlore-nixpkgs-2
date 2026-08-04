From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/i2pd: refactor with freeformed submodule (RFC42)
Date: Tue, 04 Aug 2026 18:33:03 +0000
Message-ID: <225601.rc3715196881@nixpkgs.nixlore.dev>
In-Reply-To: <225601.patch.42ddd277fbe4@nixpkgs.nixlore.dev>
References: <225601@nixpkgs.nixlore.dev> <225601.patch.42ddd277fbe4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225601#discussion_r3715196881
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/i2pd.nix b/nixos/modules/services/networking/i2pd.nix
> @@ -6,784 +6,550 @@
> [...]
> +              in="${"$"}{arg[1]}"
> +
> +              # Copy file, set permissions
> +              cp "$in" "$out"
> +              chmod u=rw,g=,o= "$out"
> +
> +              # Try substitute all known credentials
> +              for id in "${"$"}{ids[@]}"; do

[Escape mechanism for `$` in double-quoted strings is `''$`](https://nix.dev/manual/nix/2.34/language/string-interpolation.html#string)

```suggestion
              arg=(''${arg//=/ })
              out="''${arg[0]}"
              in="''${arg[1]}"

              # Copy file, set permissions
              cp "$in" "$out"
              chmod u=rw,g=,o= "$out"

              # Try substitute all known credentials
              for id in "''${ids[@]}"; do
```
