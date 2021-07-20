From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] etesync-web: init at 0.6.1, nixos/etesync-web: init module and test
Date: Tue, 20 Jul 2021 11:24:11 +0000
Message-ID: <130680.rc673034998@nixpkgs.nixlore.dev>
In-Reply-To: <130680.patch.b01164cf6d49@nixpkgs.nixlore.dev>
References: <130680@nixpkgs.nixlore.dev> <130680.patch.b01164cf6d49@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130680#discussion_r673034998
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/web-apps/etesync-web/default.nix b/pkgs/servers/web-apps/etesync-web/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +  yarnLock = ./yarn.lock;
> +  yarnNix = ./yarn.nix;
> +
> +  dontStrip = true;
> +
> +  buildPhase = (lib.optionalString (defaultServer != null) ''
> +    REACT_APP_DEFAULT_API_PATH="${defaultServer}" \
> +  '') + "yarn build";

```suggestion
  buildPhase = lib.optionalString (defaultServer != null) ''
    REACT_APP_DEFAULT_API_PATH="${defaultServer}" \
  '' + ''
    yarn build
  '';
```
