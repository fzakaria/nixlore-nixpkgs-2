From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/systemd: provide a typed interface to Exec directives
Date: Sun, 09 Jan 2022 18:13:50 +0000
Message-ID: <154154.rc780814768@nixpkgs.nixlore.dev>
In-Reply-To: <154154.patch.0a6a1fbf5334@nixpkgs.nixlore.dev>
References: <154154@nixpkgs.nixlore.dev> <154154.patch.0a6a1fbf5334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154154#discussion_r780814768
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/systemd-unit-options.nix b/nixos/lib/systemd-unit-options.nix
> @@ -231,6 +231,79 @@ in rec {
> [...]
> +          Do not consider it a failure when this command returns a non-zero
> +          exit status.
> +        '';
> +      };
> +
> +      unrestricted = mkOption {
> +        default = null;
> +        type = with types; nullOr (enum [ "all" "credentials" ]);

```suggestion
        type = types.enum [ null "all" "credentials" ]);
```
