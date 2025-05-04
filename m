From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] uefitoolPackages.new-engine: A62 -> A71
Date: Sun, 04 May 2025 10:44:01 +0000
Message-ID: <240420.rc2072582360@nixpkgs.nixlore.dev>
In-Reply-To: <240420.patch.c570df851d69@nixpkgs.nixlore.dev>
References: <240420@nixpkgs.nixlore.dev> <240420.patch.c570df851d69@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240420#discussion_r2072582360
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/system/uefitool/new-engine.nix b/pkgs/tools/system/uefitool/new-engine.nix
> @@ -0,0 +1,38 @@
> [...]
> +  patches = lib.optionals stdenv.isDarwin [ ./bundle-destination.patch ];
> +
> +  meta = {
> +    description = "UEFI firmware image viewer and editor";
> +    homepage = "https://github.com/LongSoft/uefitool";
> +    license = lib.licenses.bsd2;
> +    maintainers = with lib.maintainers; [ athre0z ];
> +    platforms = lib.platforms.linux ++ lib.platforms.darwin;

```suggestion
    platforms = lib.platforms.unix;
```
Might `unix` make more sense here? in practice that means darwin+linux as that is what our CI covers. However, it doesn't straight disregard the possibility of running this on e.g. bsd.
