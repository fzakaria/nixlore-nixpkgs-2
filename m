From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/ntfy-sh: init module
Date: Sun, 04 Sep 2022 11:20:33 +0000
Message-ID: <189269.rc962296124@nixpkgs.nixlore.dev>
In-Reply-To: <189269.patch.bbf5ba11b488@nixpkgs.nixlore.dev>
References: <189269@nixpkgs.nixlore.dev> <189269.patch.bbf5ba11b488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189269#discussion_r962296124
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/ntfy-sh.nix b/nixos/modules/services/misc/ntfy-sh.nix
> @@ -0,0 +1,49 @@
> [...]
> +      {
> +        description = "Push notifications server";
> +
> +        wantedBy = [ "multi-user.target" ];
> +        after = [ "network.target" ];
> +
> +        serviceConfig = {
> +          ExecStart = "${cfg.package}/bin/ntfy serve -c ${configuration}";

Some hardening wouldn't hurt.
