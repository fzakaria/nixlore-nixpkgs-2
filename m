From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/listmonk: init module
Date: Fri, 02 Sep 2022 13:43:24 +0000
Message-ID: <188949.rc961694515@nixpkgs.nixlore.dev>
In-Reply-To: <188949@nixpkgs.nixlore.dev>
References: <188949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188949#discussion_r961694515
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/listmonk/default.nix b/nixos/modules/services/mail/listmonk/default.nix
> @@ -0,0 +1,181 @@
> [...]
> +        };
> +      };
> +    }
> +    (mkIf cfg.database.createLocally {
> +      services.listmonk.settings."db".host = mkDefault "/run/postgresql";
> +      services.listmonk.settings."db".port = mkDefault 5432;
> +      services.listmonk.settings."db".user = mkDefault "listmonk";
> +      services.listmonk.settings."db".database = mkDefault "listmonk";

```suggestion
      services.listmonk.settings = {
        "db".host = mkDefault "/run/postgresql";
        "db".port = mkDefault 5432;
        "db".user = mkDefault "listmonk";
        "db".database = mkDefault "listmonk";
      };
```
