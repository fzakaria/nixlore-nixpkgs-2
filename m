From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] plausible: init at 1.3.0
Date: Wed, 26 May 2021 08:58:36 +0000
Message-ID: <124055.rc639534585@nixpkgs.nixlore.dev>
In-Reply-To: <124055.patch.85c7a4a20bc8@nixpkgs.nixlore.dev>
References: <124055@nixpkgs.nixlore.dev> <124055.patch.85c7a4a20bc8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124055#discussion_r639534585
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/web-apps/plausible/update.sh b/pkgs/servers/web-apps/plausible/update.sh
> @@ -0,0 +1,68 @@
> [...]
> +set -x
> +
> +dir="$(realpath $(dirname "$0"))"
> +latest="$(curl -q https://api.github.com/repos/plausible/analytics/releases/latest \
> +  | jq -r '.tag_name')"
> +nix_version="$(cut -c2- <<< "$latest")"
> +
> +if [ "$(nix-instantiate -A plausible.version --eval | xargs echo)" = "$nix_version" ];

```suggestion
if [[ "$(nix-instantiate -A plausible.version --eval --json | jq -r)" = "$nix_version" ]];
```
A bit more conceptually correct :p and also I like `[[` too much to not suggest using it
