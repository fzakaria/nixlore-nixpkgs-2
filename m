From: "zimward" <zimward@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] uefitoolPackages.new-engine: A62 -> A71
Date: Fri, 02 May 2025 16:01:34 +0000
Message-ID: <240420.rc2071829162@nixpkgs.nixlore.dev>
In-Reply-To: <240420.patch.c570df851d69@nixpkgs.nixlore.dev>
References: <240420@nixpkgs.nixlore.dev> <240420.patch.c570df851d69@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240420#discussion_r2071829162
X-GitHub-Login: zimward
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/system/uefitool/old-engine.nix b/pkgs/tools/system/uefitool/old-engine.nix
> @@ -43,15 +33,16 @@ mkDerivation rec {
> [...]
>    meta = with lib; {
>      description = "UEFI firmware image viewer and editor";
>      homepage = "https://github.com/LongSoft/uefitool";
>      license = licenses.bsd2;
> -    maintainers = [ ];
> +    maintainers = with maintainers; [ athre0z ];
>      # uefitool supposedly works on other platforms, but their build script only works on linux in nixpkgs
>      platforms = platforms.linux;

```suggestion
    maintainers = with lib.maintainers; [ athre0z ];
    # uefitool supposedly works on other platforms, but their build script only works on linux in nixpkgs
    platforms = lib.platforms.linux;
```
