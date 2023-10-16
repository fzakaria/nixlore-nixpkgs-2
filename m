From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/shiori: add web root option
Date: Mon, 16 Oct 2023 15:41:41 +0000
Message-ID: <260346.rc1360878751@nixpkgs.nixlore.dev>
In-Reply-To: <260346.patch.8da856302cf6@nixpkgs.nixlore.dev>
References: <260346@nixpkgs.nixlore.dev> <260346.patch.8da856302cf6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260346#discussion_r1360878751
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/shiori.nix b/nixos/modules/services/web-apps/shiori.nix
> @@ -40,7 +46,7 @@ in {
>        environment.SHIORI_DIR = "/var/lib/shiori";
>  
>        serviceConfig = {
> -        ExecStart = "${package}/bin/shiori serve --address '${address}' --port '${toString port}'";
> +        ExecStart = "${package}/bin/shiori serve --address '${address}' --port '${toString port}' --webroot '${webRoot}'";

In the future, it might be a good idea to create an option named `extraOpts`, like the ones in the prometheus exporters, to be used as an escape hatch if other options like these are missing. But let's just go with this for now.
