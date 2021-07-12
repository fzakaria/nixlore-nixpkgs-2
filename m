From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flake/lib.nixosSystem: add `_file`-keys for error-location if needed
Date: Mon, 12 Jul 2021 21:09:44 +0000
Message-ID: <129924.rc668258472@nixpkgs.nixlore.dev>
In-Reply-To: <129924.rc667544644@nixpkgs.nixlore.dev>
References: <129924@nixpkgs.nixlore.dev> <129924.rc667544644@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129924#discussion_r668258472
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/flake.nix b/flake.nix
> @@ -47,8 +47,16 @@
> [...]
> +                  (builtins.unsafeGetAttrPos "modules" args).file;
>                in
> -              modules ++ [
> +              (map (m:
> +                if lib.isFunction m || lib.isAttrs m then
> +                  { _file = moduleDeclarationFile; imports = [ m ]; }
> +                else
> +                  m)

You're right. I was a bit unsure whether this would eat up even more resources, but I guess it's not a big deal :)
