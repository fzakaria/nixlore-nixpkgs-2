From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] plausible: init at 1.3.0
Date: Wed, 26 May 2021 09:00:12 +0000
Message-ID: <124055.rc639535809@nixpkgs.nixlore.dev>
In-Reply-To: <124055.patch.85c7a4a20bc8@nixpkgs.nixlore.dev>
References: <124055@nixpkgs.nixlore.dev> <124055.patch.85c7a4a20bc8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124055#discussion_r639535809
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/web-apps/plausible/update.sh b/pkgs/servers/web-apps/plausible/update.sh
> @@ -0,0 +1,68 @@
> [...]
> +SRC="https://raw.githubusercontent.com/plausible/analytics/${latest}"
> +
> +package_json="$(curl -qf "$SRC/assets/package.json")"
> +fixed_tailwind_version="$(jq '.dependencies.tailwindcss' -r <<< "$package_json" | sed -e 's,^^,,g')"
> +
> +echo "$package_json" \
> +  | jq '. + {"name":"plausible","version":"'$latest'"}' \
> +  | jq '.dependencies.tailwindcss = "'"$fixed_tailwind_version"'"' \

```suggestion
  | jq '. + {"name":"plausible","version": $ENV.latest} | .dependencies.tailwindcss = $ENV.fixed_tailwind_version' \
```
