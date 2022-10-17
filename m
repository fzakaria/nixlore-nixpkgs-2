From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: add cachix watch-store service
Date: Mon, 17 Oct 2022 13:27:01 +0000
Message-ID: <196417.rc997060709@nixpkgs.nixlore.dev>
In-Reply-To: <196417.patch.dc529302fecd@nixpkgs.nixlore.dev>
References: <196417@nixpkgs.nixlore.dev> <196417.patch.dc529302fecd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196417#discussion_r997060709
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/system/cachix-watch-store.nix b/nixos/modules/services/system/cachix-watch-store.nix
> @@ -0,0 +1,77 @@
> [...]
> +      wantedBy = [ "multi-user.target" ];
> +      serviceConfig = {
> +        # we don't want to kill children processes as those are pushing packages
> +        KillMode = "process";
> +        Restart = "on-failure";
> +        DynamicUser = true;
> +        LoadCredential = [
> +          "config:${cfg.configFile}"

```suggestion
          "config:${toStringcfg.configFile}"
```
Otherwise, it gets added to the /nix/store during the nix evaluation phase.
