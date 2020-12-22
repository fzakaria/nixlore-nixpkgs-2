From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chroma: 0.8.1 -> 0.8.2
Date: Tue, 22 Dec 2020 15:13:23 +0000
Message-ID: <104494.rc547332825@nixpkgs.nixlore.dev>
In-Reply-To: <104494.patch.b3aed95a6ece@nixpkgs.nixlore.dev>
References: <104494@nixpkgs.nixlore.dev> <104494.patch.b3aed95a6ece@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104494#discussion_r547332825
X-GitHub-Login: SuperSandro2000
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

```suggestion
    commit="$(git rev-parse HEAD)"
    date=$(git show -s --format=%aI "$commit")

    substituteInPlace cmd/chroma/main.go \
      --replace 'version = "?"' 'version = "${version}"' \
      --replace 'commit  = "?"' "commit = \"$commit\"" \
      --replace 'date    = "?"' "date = \"$date\""
```

Should have noticed that earlier. Sorry about that.
