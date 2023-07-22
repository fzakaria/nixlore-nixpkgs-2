From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] netdata: detect if pipe exists
Date: Sat, 22 Jul 2023 13:44:56 +0000
Message-ID: <244789.rc1271298098@nixpkgs.nixlore.dev>
In-Reply-To: <244789.patch.cbfc9b83ed1f@nixpkgs.nixlore.dev>
References: <244789@nixpkgs.nixlore.dev> <244789.patch.cbfc9b83ed1f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244789#discussion_r1271298098
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/netdata.nix b/nixos/modules/services/monitoring/netdata.nix
> @@ -213,6 +213,7 @@ in {
>          ++ lib.optional cfg.python.enable (pkgs.python3.withPackages cfg.python.extraPackages)
>          ++ lib.optional config.virtualisation.libvirtd.enable (config.virtualisation.libvirtd.package);
>        environment = {
> +        NETDATA_PIPENAME = "/tmp/netdata-ipc";

Are you sure the pipe is there?
