From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "buildGoPackage: remove references in $out/libexec"
Date: Fri, 28 Aug 2020 11:39:45 +0000
Message-ID: <96534.rc479175500@nixpkgs.nixlore.dev>
In-Reply-To: <96534.patch.7d8cd45025a4@nixpkgs.nixlore.dev>
References: <96534@nixpkgs.nixlore.dev> <96534.patch.7d8cd45025a4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96534#discussion_r479175500
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/go-packages/generic/default.nix b/pkgs/development/go-packages/generic/default.nix
> @@ -212,7 +212,6 @@ let
>  
>      preFixup = preFixup + ''
>        find $out/bin -type f -exec ${removeExpr removeReferences} '{}' + || true
> -      find $out/libexec -type f -exec ${removeExpr removeReferences} '{}' + || true

less noise:

```
find $out/{bin,libexec} -type f 2>/dev/null | xargs -r -n 1 ${removeExpr removeReferences} || true
```
