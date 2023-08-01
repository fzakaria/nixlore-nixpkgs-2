From: "rycee" <rycee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] eclipses: 2023-03 -> 2023-06
Date: Tue, 01 Aug 2023 13:20:19 +0000
Message-ID: <246202.rc1280634675@nixpkgs.nixlore.dev>
In-Reply-To: <246202.patch.9f7801869fa8@nixpkgs.nixlore.dev>
References: <246202@nixpkgs.nixlore.dev> <246202.patch.9f7801869fa8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246202#discussion_r1280634675
X-GitHub-Login: rycee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/eclipse/update.sh b/pkgs/applications/editors/eclipse/update.sh
> @@ -0,0 +1,78 @@
> [...]
> +
> +set -o errexit
> +set -o nounset
> +
> +# scrape the downloads page for release info
> +
> +curl -s -o eclipse-dl.html https://download.eclipse.org/eclipse/downloads/
> +

Could add

```suggestion
trap "rm eclipse-dl.html" EXIT

```

instead of the cleanup below. This should be a bit more robust.
