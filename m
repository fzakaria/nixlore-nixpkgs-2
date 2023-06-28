From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] (nixos/calibre-server): Add new http & auth options
Date: Wed, 28 Jun 2023 11:01:32 +0000
Message-ID: <216497.rc1245049613@nixpkgs.nixlore.dev>
In-Reply-To: <216497.rc1245038203@nixpkgs.nixlore.dev>
References: <216497@nixpkgs.nixlore.dev> <216497.rc1245038203@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216497#discussion_r1245049613
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/calibre-server.nix b/nixos/modules/services/misc/calibre-server.nix
> @@ -18,52 +29,100 @@ in
> [...]
> -
> +      description = "Calibre Server";
> +      after = [ "network.target" ];
> +      wantedBy = [ "multi-user.target" ];
> +      serviceConfig = {
> +        User = cfg.user;
> +        Restart = "always";
> +        ExecStart = "${cfg.package}/bin/calibre-server ${lib.concatStringsSep " " cfg.libraries} ${execFlags}";

Fair enough. If needed, the meta attribute `mainProgram` can be set in the derivation so it's not needed here.
