From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nix-ld: init at 1.0.0 + nixos module
Date: Mon, 21 Mar 2022 10:03:26 +0000
Message-ID: <164260.rc830928949@nixpkgs.nixlore.dev>
In-Reply-To: <164260.rc828410974@nixpkgs.nixlore.dev>
References: <164260@nixpkgs.nixlore.dev> <164260.rc828410974@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164260#discussion_r830928949
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/nix-ld.nix b/nixos/modules/programs/nix-ld.nix
> @@ -0,0 +1,11 @@
> [...]
> +{
> +  options = {
> +    programs.nix-ld.enable = lib.mkEnableOption "nix-ld";
> +  };
> +  config = lib.mkIf config.programs.nix-ld.enable {
> +    systemd.tmpfiles.rules = [
> +      "L+ ${pkgs.nix-ld.ldPath} - - - - ${pkgs.nix-ld}/libexec/nix-ld"
> +    ];

One could unconditionally delete this path otherwise but I am scared of deleting library loader in case it was intended...
