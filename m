From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] postgresql.pkgs.citus: init at 11.3.0
Date: Thu, 18 Jan 2024 23:45:50 +0000
Message-ID: <235441.rc1458091641@nixpkgs.nixlore.dev>
In-Reply-To: <235441.patch.184a55e674dd@nixpkgs.nixlore.dev>
References: <235441@nixpkgs.nixlore.dev> <235441.patch.184a55e674dd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235441#discussion_r1458091641
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sql/postgresql/ext/citus.nix b/pkgs/servers/sql/postgresql/ext/citus.nix
> @@ -0,0 +1,36 @@
> [...]
> +
> +  preInstall = ''
> +    mkdir -p $out
> +  '';
> +
> +  installPhase = ''
> +    runHook preInstall
> +  '';

I think this can be refactored as such. But I'm a bit confused, as it doesn't seem to be doing anything.

```suggestion
  installPhase = ''
    runHook preInstall
    mkdir -p $out
    runHook postInstall
  '';
```
