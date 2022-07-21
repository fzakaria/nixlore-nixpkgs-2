From: "yrd" <yrd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] playwright: init at 1.22.0
Date: Thu, 21 Jul 2022 05:38:42 +0000
Message-ID: <171577.rc926270208@nixpkgs.nixlore.dev>
In-Reply-To: <171577.patch.cd562ab86264@nixpkgs.nixlore.dev>
References: <171577@nixpkgs.nixlore.dev> <171577.patch.cd562ab86264@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171577#discussion_r926270208
X-GitHub-Login: yrd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/playwright/update.sh b/pkgs/development/python-modules/playwright/update.sh
> @@ -0,0 +1,43 @@
> [...]
> +PLAYWRIGHT_VER=$(curl -Ls -w "%{url_effective}" -o /dev/null https://github.com/microsoft/playwright-python/releases/latest | awk -F'/' '{print $NF}' | sed 's/v//')
> +
> +PLAYWRIGHT_LINUX_X64_SHA256=$(fetch_arch "$PLAYWRIGHT_VER" "linux")
> +PLAYWRIGHT_DARWIN_X64_SHA256=$(fetch_arch "$PLAYWRIGHT_VER" "mac")
> +PLAYWRIGHT_LINUX_AARCH64_SHA256=$(fetch_arch "$PLAYWRIGHT_VER" "linux-arm64")
> +PLAYWRIGHT_DARWIN_AARCH64_SHA256=$(fetch_arch "$PLAYWRIGHT_VER" "mac-arm64")
> +
> +sed -i "s/version = \"[^\$]*\"/version = \"$PLAYWRIGHT_VER\"/" "$ROOT/default.nix"

Do we really need this line if we have `update-source-version` down below?
