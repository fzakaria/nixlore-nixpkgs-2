From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] google-cloud-sdk: 362.0.0 -> 365.0.0 and add update script
Date: Mon, 22 Nov 2021 13:43:08 +0000
Message-ID: <145346.rc754290750@nixpkgs.nixlore.dev>
In-Reply-To: <145346.rc747475313@nixpkgs.nixlore.dev>
References: <145346@nixpkgs.nixlore.dev> <145346.rc747475313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145346#discussion_r754290750
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/google-cloud-sdk/update.sh b/pkgs/tools/admin/google-cloud-sdk/update.sh
> @@ -0,0 +1,46 @@
> [...]
> +function genMainSrc() {
> +    local url="${BASE_URL}-${VERSION}-${1}-${2}.tar.gz"
> +    local sha256
> +    sha256=$(nix-prefetch-url "$url")
> +    echo "      {"
> +    echo "        url = \"${url}\";"
> +    echo "        sha256 = \"${sha256}\";"
> +    echo "      };"

Probably any update.sh uses nix-shell https://github.com/NixOS/nixpkgs/blob/master/pkgs/servers/ombi/update.sh
