From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] crater: init at 4.2.0
Date: Sat, 16 Oct 2021 17:52:46 +0000
Message-ID: <141822.rc730293078@nixpkgs.nixlore.dev>
In-Reply-To: <141822.patch.e04fe1426161@nixpkgs.nixlore.dev>
References: <141822@nixpkgs.nixlore.dev> <141822.patch.e04fe1426161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141822#discussion_r730293078
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/web-apps/crater/default.nix b/pkgs/servers/web-apps/crater/default.nix
> @@ -0,0 +1,46 @@
> [...]
> +
> +  installPhase = ''
> +    runHook preInstall
> +
> +    cp -ra crater $out
> +
> +    # symlink mutable data into the nix store due to crater path requirements
> +    rm -R $out/storage $out/.env

```suggestion
    rm -r $out/storage $out/.env
```
