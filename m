From: "Ekleog" <Ekleog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/btrbk: add module and test
Date: Mon, 21 Jun 2021 22:04:45 +0000
Message-ID: <127479.rc655734335@nixpkgs.nixlore.dev>
In-Reply-To: <127479.rc654980859@nixpkgs.nixlore.dev>
References: <127479@nixpkgs.nixlore.dev> <127479.rc654980859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127479#discussion_r655734335
X-GitHub-Login: Ekleog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/backup/btrbk.nix b/nixos/modules/services/backup/btrbk.nix
> @@ -0,0 +1,221 @@
> [...]
> +  };
> +  config = lib.mkIf (sshEnabled || serviceEnabled) {
> +    environment.systemPackages = [ pkgs.btrbk ] ++ cfg.extraPackages;
> +    security.sudo.extraRules = [
> +      {
> +        users = [ "btrbk" ];
> +        commands = [
> +          { command = "${pkgs.btrfs-progs}/bin/btrfs"; options = [ "NOPASSWD" ]; }

Oh that's right, hadn't thought that sudo wouldn't be able to filter that better, thank you :)
