From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sqlcmd: init at 0.15.3
Date: Sat, 18 Mar 2023 16:47:36 +0000
Message-ID: <221858.rc1141055351@nixpkgs.nixlore.dev>
In-Reply-To: <221858.patch.aec2229553a6@nixpkgs.nixlore.dev>
References: <221858@nixpkgs.nixlore.dev> <221858.patch.aec2229553a6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221858#discussion_r1141055351
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/database/sqlcmd/default.nix b/pkgs/development/tools/database/sqlcmd/default.nix
> @@ -0,0 +1,55 @@
> [...]
> +
> +  subPackages = [ "cmd/modern" ];
> +
> +  preCheck = ''
> +    export HOME=$(mktemp -d)
> +  '';
> +
> +  nativeBuildInputs = [ installShellFiles ];

```suggestion
  nativeBuildInputs = [ installShellFiles ];
```
`nativeBuildInputs` is buildPhase. Should be after `configurePhase` (subPackages) and before `checkPhase` (preCheck). If you don't want to change this I'll merge anyway.
