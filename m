From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] spectre-cli: init at unstable-2022-02-05
Date: Fri, 27 May 2022 08:32:08 +0000
Message-ID: <174811.rc883394605@nixpkgs.nixlore.dev>
In-Reply-To: <174811.patch.74e4125f1805@nixpkgs.nixlore.dev>
References: <174811@nixpkgs.nixlore.dev> <174811.patch.74e4125f1805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174811#discussion_r883394605
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/spectre-cli/default.nix b/pkgs/tools/security/spectre-cli/default.nix
> @@ -0,0 +1,67 @@
> [...]
> +    "-DBUILD_SPECTRE_TESTS=ON"
> +  ];
> +
> +  preConfigure = ''
> +    # The default buildPhase wants to create a ´build´ dir so we rename the build script to stop conflicts.
> +    mv build build.sh
> +  '';
> +

```suggestion
  doCheck = true;
```
