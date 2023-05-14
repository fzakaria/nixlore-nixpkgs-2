From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] Add SerenityOS as target
Date: Sun, 14 May 2023 13:07:37 +0000
Message-ID: <186484.rc1193144338@nixpkgs.nixlore.dev>
In-Reply-To: <186484.patch.4a9aded5d892@nixpkgs.nixlore.dev>
References: <186484@nixpkgs.nixlore.dev> <186484.patch.4a9aded5d892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186484#discussion_r1193144338
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/serenity/libc.nix b/pkgs/os-specific/serenity/libc.nix
> @@ -0,0 +1,105 @@
> [...]
> +                Userland/Libraries/LibC \
> +                -name '*.h' -print)
> +        for header in $FILES; do
> +          target=$(echo "$header" | sed -e "s|Userland/Libraries/LibC||")
> +          mkdir -p "$(dirname "$out/include/$target")"
> +          cp "$header" "$out/include/$target"
> +        done
> +      '';

I'd rather this lived in its own file, and was a proper package with a meta attribute and stuff.
