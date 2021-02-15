From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] go: default to 1.16, use binary bootstrap for all platforms
Date: Mon, 15 Feb 2021 23:19:02 +0000
Message-ID: <113230.rc576466256@nixpkgs.nixlore.dev>
In-Reply-To: <113230.patch.79302551aad7@nixpkgs.nixlore.dev>
References: <113230@nixpkgs.nixlore.dev> <113230.patch.79302551aad7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113230#discussion_r576466256
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/go/print-hashes.sh b/pkgs/development/compilers/go/print-hashes.sh
> @@ -0,0 +1,26 @@
> [...]
> +    echo "No version supplied"
> +    exit -1
> +fi
> +
> +for PLATFORM in "${PLATFORMS[@]}"
> +do
> +    URL="$BASEURL/go$VERSION.$PLATFORM.tar.gz"
> +    SHA256=$(curl -sSfL $URL | shasum -a 256 | cut -d ' ' -f 1)

We could use the API for this: https://golang.org/dl/?mode=json&include=all
