From: "erictapen" <erictapen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] smokeping service improvements
Date: Mon, 01 Nov 2021 15:51:54 +0000
Message-ID: <144127.rc740322019@nixpkgs.nixlore.dev>
In-Reply-To: <144127.patch.a65e7f011f36@nixpkgs.nixlore.dev>
References: <144127@nixpkgs.nixlore.dev> <144127.patch.a65e7f011f36@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144127#discussion_r740322019
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/smokeping.nix b/nixos/modules/services/networking/smokeping.nix
> @@ -311,15 +328,23 @@ in
> [...]
>        requires = [ "smokeping.service"];
> -      partOf = [ "smokeping.service"];
>        path = with pkgs; [ bash rrdtool smokeping thttpd ];
> -      script = ''thttpd -u ${cfg.user} -c "**.fcgi" -d ${smokepingHome} -p ${builtins.toString cfg.port} -D -nos'';
> -      serviceConfig.Restart = "always";
> +      serviceConfig = {
> +        Restart = "always";
> +        ExecStart = lib.concatStringsSep " " (lib.concatLists [

What is the necessity of `concatLists` on a list of single entry lists? Why not use just a list?
