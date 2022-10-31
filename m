From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] open-stage-control: only regen node deps when version changes
Date: Mon, 31 Oct 2022 11:58:53 +0000
Message-ID: <197708.rc1009332841@nixpkgs.nixlore.dev>
In-Reply-To: <197708.rc1008894512@nixpkgs.nixlore.dev>
References: <197708@nixpkgs.nixlore.dev> <197708.rc1008894512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197708#discussion_r1009332841
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/open-stage-control/update.sh b/pkgs/applications/audio/open-stage-control/update.sh
> @@ -8,18 +8,20 @@ nixpkgs="$(git rev-parse --show-toplevel || (printf 'Could not find root of nixp
> [...]
> -# Lock dependencies with node2nix
> -node2nix \
> -  --node-env "$nixpkgs"/pkgs/development/node-packages/node-env.nix \
> -  --nodejs-16 \
> -  --input "$nixpkgs"/pkgs/applications/audio/open-stage-control/package.json \
> -  --output "$nixpkgs"/pkgs/applications/audio/open-stage-control/node-packages.nix \
> -  --composition "$nixpkgs"/pkgs/applications/audio/open-stage-control/node-composition.nix
> +if [ "$updated" -gt 0 ]; then

Thank you for the review!!

This and the previous suggested change do not actually seem to work (notice that it always goes to the `if` branch for if the source version was not updated):

```
[I] lily@bina ~/s/nixpkgs (master)> nix-shell -p common-updater-scripts --run 'updated="$(update-source-version open-stage-control 1.19.1 --print-changes)"; if [[ -v updated ]]; then echo "*** not updated"; else echo "*** updated"; fi; echo "$updated"'
*** not updated
[{"attrPath":"open-stage-control","oldVersion":"1.18.3","newVersion":"1.19.1","files":["/home/lily/src/nixpkgs/pkgs/applications/audio/open-stage-control/default.nix"]}]
[I] lily@bina ~/s/nixpkgs (master)> nix-shell -p common-updater-scripts --run 'updated="$(update-source-version open-stage-control 1.19.1 --print-changes)"; if [[ -v updated ]]; then echo "*** not updated"; else echo "*** updated"; fi; echo "$updated"'
update-source-version: New version same as old version, nothing to do.
*** not updated
[]
```
