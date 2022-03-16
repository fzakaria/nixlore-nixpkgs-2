From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nix-ld: init at 1.0.0 + nixos module
Date: Wed, 16 Mar 2022 20:19:02 +0000
Message-ID: <164260.rc828410974@nixpkgs.nixlore.dev>
In-Reply-To: <164260.patch.a98ea7e6f874@nixpkgs.nixlore.dev>
References: <164260@nixpkgs.nixlore.dev> <164260.patch.a98ea7e6f874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164260#discussion_r828410974
X-GitHub-Login: zimbatm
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

I think this symlink would stay around if nix-ld gets disabled in another system switch. Unless systems tmpfiles keeps track of the diff and sweeps?

I don't really have a good solution for that. Probably, we want something similar to terraform that keeps a state file and that gets invoked during activation. That would be a whole project in itself.
