From: "etu" <etu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] php: Provide an update script.
Date: Thu, 05 Jan 2023 12:36:35 +0000
Message-ID: <180827.rc1062426258@nixpkgs.nixlore.dev>
In-Reply-To: <180827.patch.142ac0ba91bf@nixpkgs.nixlore.dev>
References: <180827@nixpkgs.nixlore.dev> <180827.patch.142ac0ba91bf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180827#discussion_r1062426258
X-GitHub-Login: etu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/php/generic.nix b/pkgs/development/interpreters/php/generic.nix
> @@ -300,6 +304,19 @@ let
> [...]
> +                  PATH=${lib.makeBinPath [ common-updater-scripts curl jq ]}
> +                  new_version=$(curl --silent "https://www.php.net/releases/active" | jq --raw-output '."${lib.versions.major version}"."${lib.versions.majorMinor version}".version')
> +                  update-source-version "$UPDATE_NIX_ATTR_PATH.unwrapped" "$new_version" "--file=$1"
> +                '';
> +              in [
> +                script
> +                # Passed as an argument so that update.nix can ensure it does not become a store path.
> +                ./${lib.versions.majorMinor version}.nix

```suggestion
                (./. + "/${lib.versions.majorMinor version}.nix")
```

To work with all supported versions of nix.
