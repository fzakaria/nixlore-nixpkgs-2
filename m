From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Various lua changes/cleanup
Date: Sat, 11 Sep 2021 22:47:54 +0000
Message-ID: <136615.rc706700437@nixpkgs.nixlore.dev>
In-Reply-To: <136615.patch.496b8abf789b@nixpkgs.nixlore.dev>
References: <136615@nixpkgs.nixlore.dev> <136615.patch.496b8abf789b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136615#discussion_r706700437
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/xmpp/prosody/default.nix b/pkgs/servers/xmpp/prosody/default.nix
> @@ -1,19 +1,24 @@
> [...]
> -assert withLibevent -> luaevent != null;
> -assert withDBI -> luadbi != null;
> -
>  with lib;
>  
>  
> +let
> +  luaEnv = lua.withPackages(p: with p;[

```suggestion
  luaEnv = lua.withPackages(p: with p; [
```
