From: "Church-" <Church-@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] Teleport SSH/PKI Cluster Module: Init
Date: Mon, 27 Jul 2020 14:56:00 +0000
Message-ID: <93836.rc460952270@nixpkgs.nixlore.dev>
In-Reply-To: <93836.rc460573701@nixpkgs.nixlore.dev>
References: <93836@nixpkgs.nixlore.dev> <93836.rc460573701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93836#discussion_r460952270
X-GitHub-Login: Church-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/teleport.nix b/nixos/modules/services/networking/teleport.nix
> @@ -0,0 +1,76 @@
> [...]
> +
> +    config = mkIf cfg.enable {
> +      systemd.services.teleport = {
> +        wantedBy = [ "multi-user.target" ];
> +        after    = [ "network.target" ];
> +        serviceConfig = {
> +          User = "root";
> +          ExecStart = ''${pkgs.teleport}/bin/teleport start ${cmdlineArgs}'';

The cmdLineArgs stanza are for a coming change, since you can specify options directly via the cmd line and I plan to expose them via the module soon.

Noted on "
