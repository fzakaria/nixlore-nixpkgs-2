From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tlp: 1.3.1 -> 1.4.0
Date: Sat, 16 Oct 2021 17:58:20 +0000
Message-ID: <141845.rc730293684@nixpkgs.nixlore.dev>
In-Reply-To: <141845.patch.92daf01de69c@nixpkgs.nixlore.dev>
References: <141845@nixpkgs.nixlore.dev> <141845.patch.92daf01de69c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141845#discussion_r730293684
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/tlp/default.nix b/pkgs/tools/misc/tlp/default.nix
> @@ -107,12 +112,16 @@
> [...]
>          $out/share/tlp/tlp-func-base
>        )
>        for f in "''${fixup_bash[@]}"; do
>          sed -i '2iexport PATH=${paths}:$PATH' "$f"
>        done
> +
> +      rm -rf $out/var
> +      rm -rf $out/share/metainfo

```suggestion
      rm -r $out/var
      rm -r $out/share/metainfo
```
