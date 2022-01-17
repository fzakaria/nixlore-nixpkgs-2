From: "iblech" <iblech@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ethercalc: new package and service
Date: Mon, 17 Jan 2022 12:55:23 +0000
Message-ID: <155252.rc785981936@nixpkgs.nixlore.dev>
In-Reply-To: <155252.rc785494859@nixpkgs.nixlore.dev>
References: <155252@nixpkgs.nixlore.dev> <155252.rc785494859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155252#discussion_r785981936
X-GitHub-Login: iblech
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/ethercalc.nix b/nixos/modules/services/web-apps/ethercalc.nix
> @@ -0,0 +1,47 @@
> [...]
> +  cfg = config.services.ethercalc;
> +in {
> +  options = {
> +    services.ethercalc = {
> +      enable = mkEnableOption "ethercalc, an online collaborative spreadsheet server (persistent state will be maintained under <filename>/var/lib/ethercalc</filename>)";
> +
> +      package = mkOption {
> +        default = pkgs.ethercalc;

Right, it didn't have commits in over a year, but the project is still active in the issue tracker. It is a good and stable piece of software which doesn't really need new features. However, I am a bit concerned regarding version bumps in the lock file, because they won't happen. Perhaps we should indicate this somewhere.
