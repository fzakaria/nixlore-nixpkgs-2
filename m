From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/i2pd: refactor with freeformed submodule (RFC42)
Date: Thu, 23 Jul 2026 18:35:44 +0000
Message-ID: <225601.rc3640495259@nixpkgs.nixlore.dev>
In-Reply-To: <225601.patch.42ddd277fbe4@nixpkgs.nixlore.dev>
References: <225601@nixpkgs.nixlore.dev> <225601.patch.42ddd277fbe4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225601#discussion_r3640495259
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/i2pd.nix b/nixos/modules/services/networking/i2pd.nix
> @@ -6,784 +6,550 @@
> [...]
> +    in
> +    lib.mkIf cfg.enable {
> +      systemd.services.i2pd = {
> +        description = "Minimal I2P router";
> +        after = [ "network.target" ];
> +        wantedBy = [ "multi-user.target" ];
> +        unitConfig = rec {
> +          AssertPathExists = map (cred: cred.path) credentials;

I think this might be double the work. `LoadCredentials` already checks the existence of the files and gives a reasonable error message, no?
