From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] Zammad
Date: Tue, 01 Feb 2022 20:26:30 +0000
Message-ID: <157693.rc796983142@nixpkgs.nixlore.dev>
In-Reply-To: <157693.patch.13e35662ccfc@nixpkgs.nixlore.dev>
References: <157693@nixpkgs.nixlore.dev> <157693.patch.13e35662ccfc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157693#discussion_r796983142
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/development/zammad.nix b/nixos/modules/services/development/zammad.nix
> @@ -0,0 +1,217 @@
> [...]
> +      home = cfg.dataDir;
> +      group = "zammad";
> +    };
> +
> +    users.groups.zammad = {};
> +
> +    services.postgresql = {
> +      enable = true;

that doesn't look like a good thing to be honest. it can be an *option* (`createLocalDatabase` or similar), but enabling a local postgres by default is a big hammer when remote servers could also be used. if you use the unix socket for postgres you could avoid the whole username/password dance and use unix peer authentication instead. :)
