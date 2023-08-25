From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/locate: ensure first run and clean up
Date: Fri, 25 Aug 2023 17:05:57 +0000
Message-ID: <251356.rc1305925119@nixpkgs.nixlore.dev>
In-Reply-To: <251356.patch.ffee2aacef7e@nixpkgs.nixlore.dev>
References: <251356@nixpkgs.nixlore.dev> <251356.patch.ffee2aacef7e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251356#discussion_r1305925119
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/misc/locate.nix b/nixos/modules/misc/locate.nix
> @@ -6,13 +6,20 @@ let
> [...]
> +  db = "${dir}/locatedb";
> +
>  in
>  {
>    imports = [
>      (mkRenamedOptionModule [ "services" "locate" "period" ] [ "services" "locate" "interval" ])
>      (mkRemovedOptionModule [ "services" "locate" "includeStore" ] "Use services.locate.prunePaths")
> +    (mkRemovedOptionModule [ "services" "locate" "output" ] "Systemd manages the path now")

```suggestion
    (mkRemovedOptionModule [ "services" "locate" "output" ] "The path is now hardcoded and managed by Systemd")
```
