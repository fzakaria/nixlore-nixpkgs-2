From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] open-stage-control: only regen node deps when version changes
Date: Mon, 31 Oct 2022 12:00:04 +0000
Message-ID: <197708.rc1009333802@nixpkgs.nixlore.dev>
In-Reply-To: <197708.rc1008894512@nixpkgs.nixlore.dev>
References: <197708@nixpkgs.nixlore.dev> <197708.rc1008894512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197708#discussion_r1009333802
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

Oh I see the confusion (just saw message on the review itself). `[ "$updated" -gt 0 ]` is relying on the number of packages updated, not the string length

```
[I] lily@bina ~/s/nixpkgs (master)> echo '[]' | jq -r 'length'
0
[I] lily@bina ~/s/nixpkgs (master)> echo '[{}]' | jq -r 'length'
1
[I] lily@bina ~/s/nixpkgs (master)> echo '[{}, {}]' | jq -r 'length'
2
```
