From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos/pam: add pwquality
Date: Mon, 20 Oct 2025 09:26:25 +0000
Message-ID: <158513.rc2444363677@nixpkgs.nixlore.dev>
In-Reply-To: <158513.rc2443355570@nixpkgs.nixlore.dev>
References: <158513@nixpkgs.nixlore.dev> <158513.rc2443355570@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158513#discussion_r2444363677
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/pwquality/default.nix b/nixos/modules/security/pwquality/default.nix
> @@ -0,0 +1,96 @@
> [...]
> +  options = {
> +    security.pwquality = {
> +      package = lib.mkPackageOption pkgs "libpwquality" { };
> +
> +      pam = {
> +        # enabled and enforced between pam.nix
> +        # setting adopted by definition in pamOpts for `security.pam.services.<name>.pwquality`
> +        enable = lib.mkEnableOption "PAM pwquality system globally to enforce complex passwords";

I'm happy to move it :)
