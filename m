From: "Majiir" <Majiir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rosenpass: refactor, add module and test
Date: Thu, 21 Sep 2023 02:34:44 +0000
Message-ID: <254813.rc1332373193@nixpkgs.nixlore.dev>
In-Reply-To: <254813.patch.ed1399a80fc3@nixpkgs.nixlore.dev>
References: <254813@nixpkgs.nixlore.dev> <254813.patch.ed1399a80fc3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254813#discussion_r1332373193
X-GitHub-Login: Majiir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/rosenpass.nix b/nixos/modules/services/networking/rosenpass.nix
> @@ -0,0 +1,178 @@
> [...]
> +      createHome = false;
> +      group = cfg.group;
> +    };
> +
> +    users.groups."${cfg.group}" = {};
> +
> +    # NOTE: It would be possible to use systemd credentials for pqsk.
> +    # <https://systemd.io/CREDENTIALS/>

It would be a good idea to use `LoadCredential` by default. That will make it possible to use `DynamicUser` as commented elsewhere.
