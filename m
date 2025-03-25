From: "malikwirin" <malikwirin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nix-monitored: init + nixos module
Date: Tue, 25 Mar 2025 09:50:07 +0000
Message-ID: <207108.rc2011720721@nixpkgs.nixlore.dev>
In-Reply-To: <207108.patch.5dddc10db996@nixpkgs.nixlore.dev>
References: <207108@nixpkgs.nixlore.dev> <207108.patch.5dddc10db996@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207108#discussion_r2011720721
X-GitHub-Login: malikwirin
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

Should propably use the modern key words `final` and ` prev`
