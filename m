From: "mrcjkb" <mrcjkb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lunarvim: init 1.3.0
Date: Sun, 24 Sep 2023 20:06:53 +0000
Message-ID: <257063.rc1335238611@nixpkgs.nixlore.dev>
In-Reply-To: <257063.patch.266e0f99a483@nixpkgs.nixlore.dev>
References: <257063@nixpkgs.nixlore.dev> <257063.patch.266e0f99a483@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257063#discussion_r1335238611
X-GitHub-Login: mrcjkb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/lu/lunarvim/package.nix b/pkgs/by-name/lu/lunarvim/package.nix
> @@ -0,0 +1,101 @@
> [...]
> +    for formatFolder in utils/desktop/* ; do
> +      if ! [[ -d "$formatFolder" ]] ; then
> +        continue
> +      fi
> +      format=$(basename "$formatFolder")
> +      targetFormatFolder="$out/share/icons/hicolor/$format/apps"
> +      mkdir -p "$targetFormatFolder"
> +      cp -r "$formatFolder"/* "$targetFormatFolder"

```suggestion
      install -Dm444 "$formatFolder"/* -t "$targetFormatFolder"
```
