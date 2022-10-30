From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] open-stage-control: only regen node deps when version changes
Date: Sun, 30 Oct 2022 16:49:05 +0000
Message-ID: <197708.rc1008894512@nixpkgs.nixlore.dev>
In-Reply-To: <197708.patch.82631e1c1d08@nixpkgs.nixlore.dev>
References: <197708@nixpkgs.nixlore.dev> <197708.patch.82631e1c1d08@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197708#discussion_r1008894512
X-GitHub-Login: SuperSandro2000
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

```suggestion
if [[ -v updated ]]; then
  exit
fi
```
