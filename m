From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] searx: allow running on priviledged ports.
Date: Sat, 27 Jun 2020 07:22:49 +0000
Message-ID: <91587.rc446496308@nixpkgs.nixlore.dev>
In-Reply-To: <91587.patch.572af759df70@nixpkgs.nixlore.dev>
References: <91587@nixpkgs.nixlore.dev> <91587.patch.572af759df70@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91587#discussion_r446496308
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/searx.nix b/nixos/modules/services/networking/searx.nix
> @@ -47,16 +47,16 @@ in
> [...]
> -        createHome = true;
> -        home = "/var/lib/searx";
> -      };
> +   users.users.searx = {
> +      uid = config.ids.uids.searx;
> +      description = "Searx user";
> +      createHome = true;
> +      home = "/var/lib/searx";

You should use the systemd `StateDirectory` mechanism, instead.
Basically, remove the two lines here and add a `serviceConfig.StateDirectory = "searx";`, this will create a directory with the right permissions.
