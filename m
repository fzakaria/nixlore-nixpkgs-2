From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] erlang: add updateScript and update versions
Date: Mon, 12 Apr 2021 14:41:17 +0000
Message-ID: <118831.rc611690962@nixpkgs.nixlore.dev>
In-Reply-To: <118831.patch.be8d304b836c@nixpkgs.nixlore.dev>
References: <118831@nixpkgs.nixlore.dev> <118831.patch.be8d304b836c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118831#discussion_r611690962
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/erlang/generic-builder.nix b/pkgs/development/interpreters/erlang/generic-builder.nix
> @@ -103,6 +105,26 @@ in stdenv.mkDerivation ({
> [...]
> +    updateScript =
> +      let major = builtins.head (builtins.splitVersion version);
> +      in writeScript "update.sh" ''
> +      #!${stdenv.shell}
> +      set -ox errexit
> +      PATH=${
> +        lib.makeBinPath [ common-updater-scripts coreutils git gnused ]
> +      }

```suggestion
      PATH=${lib.makeBinPath [ common-updater-scripts coreutils git gnused ]}
```
