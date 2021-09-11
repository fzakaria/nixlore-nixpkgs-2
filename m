From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Various lua changes/cleanup
Date: Sat, 11 Sep 2021 22:52:10 +0000
Message-ID: <136615.rc706700847@nixpkgs.nixlore.dev>
In-Reply-To: <136615.patch.496b8abf789b@nixpkgs.nixlore.dev>
References: <136615@nixpkgs.nixlore.dev> <136615.patch.496b8abf789b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136615#discussion_r706700847
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vis/default.nix b/pkgs/applications/editors/vis/default.nix
> @@ -1,8 +1,11 @@
>  { lib, stdenv, fetchFromGitHub, pkg-config, makeWrapper, makeDesktopItem
> -, ncurses, libtermkey, lpeg, lua
> +, ncurses, libtermkey, lua
>  , acl ? null, libselinux ? null
>  }:
>  
> +let
> +  luaEnv = lua.withPackages(ps: [ps.lpeg]);

```suggestion
  luaEnv = lua.withPackages(ps: [ ps.lpeg ]);
```
