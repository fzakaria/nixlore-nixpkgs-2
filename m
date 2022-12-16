From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] symfony-cli: add missing compilation flags
Date: Fri, 16 Dec 2022 09:25:51 +0000
Message-ID: <206149.rc1050533774@nixpkgs.nixlore.dev>
In-Reply-To: <206149.patch.1ee4f9c11e5a@nixpkgs.nixlore.dev>
References: <206149@nixpkgs.nixlore.dev> <206149.patch.1ee4f9c11e5a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206149#discussion_r1050533774
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/symfony-cli/default.nix b/pkgs/development/tools/symfony-cli/default.nix
> @@ -12,12 +12,20 @@ buildGoModule rec {
> [...]
>    postInstall = ''
>      mv $out/bin/symfony-cli $out/bin/symfony
>    '';
>  
>    # Tests requires network access
> -  doCheck = false;
> +  checkPhase = ''
> +    $GOPATH/bin/symfony-cli

When overriding `checkPhase`, you should also provide `runHook preCheck` and `runHook postCheck`. See <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md> for more info.

Though, in this case, it might be better to use `passthru.tests` instead of replacing `checkPhase` so that it can be verified it works outside of the build environment (in a cleaner environment, more representative of actual users’ systems). And also so that we can re-instate `doCheck` when we manage to fix it.

https://github.com/NixOS/nixpkgs/blob/8bc6f346d4d17469205ab23ec92f0222311fc354/pkgs/tools/misc/osm2pgsql/default.nix#L49-L51
