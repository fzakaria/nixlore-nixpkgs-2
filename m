From: "msfjarvis" <msfjarvis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nerdfonts: 3.0.0 -> 3.0.1
Date: Tue, 16 May 2023 08:08:48 +0000
Message-ID: <231749.rc1194780292@nixpkgs.nixlore.dev>
In-Reply-To: <231749.rc1193048120@nixpkgs.nixlore.dev>
References: <231749@nixpkgs.nixlore.dev> <231749.rc1193048120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231749#discussion_r1194780292
X-GitHub-Login: msfjarvis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/fonts/nerdfonts/update.sh b/pkgs/data/fonts/nerdfonts/update.sh
> @@ -20,7 +20,7 @@ while
>    read -r name
>    read -r url
>  do
> -    printf '  "%s" = "%s";\n' "${name%.*}" "$(nix-prefetch-url "$url")" >>"$dirname/shas.nix"
> -done < <(jq -r '.assets[] | .name, .browser_download_url' <<<"$latest_release")
> +    printf '  "%s" = "%s";\n' "${name%%.*}" "$(nix-prefetch-url "$url")" >>"$dirname/shas.nix"
> +done < <(jq -r '.assets[] | .name, .browser_download_url | select(test("xz"))' <<<"$latest_release")

Changed this around a bit to make the intention more obvious

`.assets[] | select(.name | test("xz")) | .name, .browser_download_url`
