From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chroma: 0.8.1 -> 0.8.2
Date: Tue, 22 Dec 2020 15:21:05 +0000
Message-ID: <104494.rc547337154@nixpkgs.nixlore.dev>
In-Reply-To: <104494.rc547332825@nixpkgs.nixlore.dev>
References: <104494@nixpkgs.nixlore.dev> <104494.rc547332825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104494#discussion_r547337154
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/text/chroma/default.nix b/pkgs/tools/text/chroma/default.nix
> @@ -1,16 +1,34 @@
> [...]
> +
> +    commit="$(git rev-parse HEAD)"
> +    substituteInPlace cmd/chroma/main.go \
> +      --replace 'commit  = "?"' "commit = \"$commit\""
> +
> +    date=$(git show -s --format=%aI "$commit")
> +    substituteInPlace cmd/chroma/main.go \
> +      --replace 'date    = "?"' "date = \"$date\""

or I should've 🤦🏻. Fixed now.
