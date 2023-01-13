From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nheko: 0.10.2 -> 0.11.0
Date: Fri, 13 Jan 2023 02:58:53 +0000
Message-ID: <210471.rc1068872903@nixpkgs.nixlore.dev>
In-Reply-To: <210471.patch.a6276cce2180@nixpkgs.nixlore.dev>
References: <210471@nixpkgs.nixlore.dev> <210471.patch.a6276cce2180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210471#discussion_r1068872903
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/nheko/default.nix b/pkgs/applications/networking/instant-messengers/nheko/default.nix
> @@ -88,11 +90,11 @@ mkDerivation rec {
> [...]
>      description = "Desktop client for the Matrix protocol";
>      homepage = "https://github.com/Nheko-Reborn/nheko";
> +    license = licenses.gpl3Plus;
>      maintainers = with maintainers; [ ekleog fpletz ];
>      platforms = platforms.all;
>      # Should be fixable if a higher clang version is used, see:
>      # https://github.com/NixOS/nixpkgs/pull/85922#issuecomment-619287177
>      broken = stdenv.targetPlatform.isDarwin;

```suggestion
    broken = stdenv.hostPlatform.isDarwin;
```
