From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/systemd: provide a typed interface to Exec directives
Date: Sun, 09 Jan 2022 18:19:06 +0000
Message-ID: <154154.rc780815262@nixpkgs.nixlore.dev>
In-Reply-To: <154154.patch.0a6a1fbf5334@nixpkgs.nixlore.dev>
References: <154154@nixpkgs.nixlore.dev> <154154.patch.0a6a1fbf5334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154154#discussion_r780815262
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/systemd-unit-options.nix b/nixos/lib/systemd-unit-options.nix
> @@ -231,6 +231,79 @@ in rec {
> [...]
> +          To apply all systemd substitutions to a string use `{ substitute = "..."; }`.
> +        '';
> +      };
> +    };
> +
> +    config = {
> +      exe = mkIf (config.script != null)
> +        (mkDerivedConfig (options.script) builtins.toFile);

You'll need a `writeScriptBin` here, both to make it executable and to allow store path references.
