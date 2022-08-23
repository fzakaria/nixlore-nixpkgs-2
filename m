From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Heroic Game Launcher repackaging
Date: Tue, 23 Aug 2022 09:20:12 +0000
Message-ID: <187960.rc952368702@nixpkgs.nixlore.dev>
In-Reply-To: <187960.patch.1abe038db935@nixpkgs.nixlore.dev>
References: <187960@nixpkgs.nixlore.dev> <187960.patch.1abe038db935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187960#discussion_r952368702
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/heroic/default.nix b/pkgs/games/heroic/default.nix
> @@ -1,39 +1,75 @@
> [...]
> +      "--frozen-lockfile"
> +      "--ignore-engines"
> +      "--ignore-scripts"
> +    ];
> +  in ''
> +    yarn ${lib.escapeShellArgs yarnFlags} --lockfile ${yarnLock} build-electron
> +    yarn ${lib.escapeShellArgs yarnFlags} --lockfile ${yarnLock} build
> +  '';

```suggestion
  postBuild = let
    yarnCmd = "yarn --production --offline --frozen-lockfile --ignore-engines --ignore-scripts --lockfile ${yarnLock}"
  in ''
    ${yarnCmd} build-electron
    ${yarnCmd} build
  '';
```
