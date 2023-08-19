From: "NobbZ" <NobbZ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] added gazou package
Date: Sat, 19 Aug 2023 06:42:31 +0000
Message-ID: <250029.rc1299135813@nixpkgs.nixlore.dev>
In-Reply-To: <250029.r1585582241@nixpkgs.nixlore.dev>
References: <250029@nixpkgs.nixlore.dev> <250029.r1585582241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250029#discussion_r1299135813
X-GitHub-Login: NobbZ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/gazou/default.nix b/pkgs/development/tools/gazou/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +  cmakeArgs = [
> +    "-DGUI=ON"
> +  ];
> +
> +  meta = {
> +    description = "A OCR for Japanese and Chinese Characters";
> +    license = lib.licenses.gpl3Only;
> +    maintainers = with stdenv.lib.maintainers; [ jaminW55 ];

The attribute `lib` in `stdenv` doesn't exist.

Please use `lib` directly.

Also `jaminW55` does not exist in `maintainers/maintainer-list.nix`, please add yourself there in a commit **before** referencing yourself here.

```suggestion
    maintainers = with lib.maintainers; [ jaminW55 ];
```
