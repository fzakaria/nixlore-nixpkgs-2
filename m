From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/garage: allow unsafe replication modes, restart on config change
Date: Fri, 02 Jun 2023 12:13:44 +0000
Message-ID: <235440.rc1214297298@nixpkgs.nixlore.dev>
In-Reply-To: <235440.patch.c4f727c94420@nixpkgs.nixlore.dev>
References: <235440@nixpkgs.nixlore.dev> <235440.patch.c4f727c94420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235440#discussion_r1214297298
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/garage.nix b/nixos/modules/services/web-servers/garage.nix
> @@ -49,7 +49,7 @@ in
>  
>            replication_mode = mkOption {
>              default = "none";
> -            type = types.enum ([ "none" "1" "2" "3" 1 2 3 ]);
> +            type = types.enum ([ "none" "1" "2" "3" "2-dangerous" "3-dangerous" 1 2 3 ]);

While we are at it, is there any particular reason why `3-degraded` is missing from this `enum`? :)
Docs: https://garagehq.deuxfleurs.fr/documentation/reference-manual/configuration/#replication-mode

```suggestion
            type = types.enum ([ "none" "1" "2" "3" "2-dangerous" "3-dangerous" "3-degraded" 1 2 3 ]);
```
