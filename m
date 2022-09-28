From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] akkoma: init at 3.5.0
Date: Wed, 28 Sep 2022 19:56:48 +0000
Message-ID: <192285.rc982808401@nixpkgs.nixlore.dev>
In-Reply-To: <192285.patch.628b61f33fcb@nixpkgs.nixlore.dev>
References: <192285@nixpkgs.nixlore.dev> <192285.patch.628b61f33fcb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192285#discussion_r982808401
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/akkoma/admin-fe/default.nix b/pkgs/servers/akkoma/admin-fe/default.nix
> @@ -0,0 +1,85 @@
> [...]
> +    cp ${./yarn.lock} yarn.lock
> +  '';
> +
> +  configurePhase = ''
> +    runHook preConfigure
> +
> +    export HOME="$PWD/tmp"
> +    mkdir -p $HOME

```suggestion
    export HOME="$(mktemp -d)"
```
