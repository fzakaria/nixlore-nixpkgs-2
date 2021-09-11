From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Various lua changes/cleanup
Date: Sat, 11 Sep 2021 22:48:23 +0000
Message-ID: <136615.rc706700474@nixpkgs.nixlore.dev>
In-Reply-To: <136615.patch.496b8abf789b@nixpkgs.nixlore.dev>
References: <136615@nixpkgs.nixlore.dev> <136615.patch.496b8abf789b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136615#discussion_r706700474
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/lua-modules/lib.nix b/pkgs/development/lua-modules/lib.nix
> @@ -0,0 +1,63 @@
> [...]
> +
> +  /* Convert derivation to a lua module.
> +    so that luaRequireModules can be run later
> +  */
> +  toLuaModule = drv:
> +    drv.overrideAttrs( oldAttrs: {
> +      # Use passthru in order to prevent rebuilds when possible.
> +      passthru = (oldAttrs.passthru or {})// {

```suggestion
      passthru = (oldAttrs.passthru or {}) // {
```
