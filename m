From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nix-monitored: init + nixos module
Date: Fri, 26 Sep 2025 17:01:19 +0000
Message-ID: <207108.rc2382959039@nixpkgs.nixlore.dev>
In-Reply-To: <207108.rc2011720721@nixpkgs.nixlore.dev>
References: <207108@nixpkgs.nixlore.dev> <207108.rc2011720721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207108#discussion_r2382959039
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/nix-monitored.nix b/nixos/modules/programs/nix-monitored.nix
> @@ -0,0 +1,40 @@
> [...]
> +
> +  config =
> +    let package = cfg.package.override { withNotify = cfg.notify; }; in
> +    lib.mkIf cfg.enable {
> +      nix.package = package;
> +      environment.systemPackages = [ cfg.fallbackPackage ];
> +      nixpkgs.overlays = [
> +        (self: super: {

Let's not nit about style issues.
