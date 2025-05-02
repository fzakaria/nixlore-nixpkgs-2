From: "zimward" <zimward@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] uefitoolPackages.new-engine: A62 -> A71
Date: Fri, 02 May 2025 16:00:17 +0000
Message-ID: <240420.rc2071827628@nixpkgs.nixlore.dev>
In-Reply-To: <240420.patch.c570df851d69@nixpkgs.nixlore.dev>
References: <240420@nixpkgs.nixlore.dev> <240420.patch.c570df851d69@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240420#discussion_r2071827628
X-GitHub-Login: zimward
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/system/uefitool/new-engine.nix b/pkgs/tools/system/uefitool/new-engine.nix
> @@ -0,0 +1,37 @@
> [...]
> +
> +  meta = with lib; {
> +    description = "UEFI firmware image viewer and editor";
> +    homepage = "https://github.com/LongSoft/uefitool";
> +    license = licenses.bsd2;
> +    maintainers = with maintainers; [ athre0z ];
> +    platforms = platforms.linux ++ platforms.darwin;
> +  };

```suggestion
  meta = {
    description = "UEFI firmware image viewer and editor";
    homepage = "https://github.com/LongSoft/uefitool";
    license = lib.licenses.bsd2;
    maintainers = with lib.maintainers; [ athre0z ];
    platforms = lib.platforms.linux ++ lib.platforms.darwin;
    mainProgram = "UEFITool"
  };
```
The usage of `with lib;` outside of small scopes has been considered as an anti-pattern fore some time now in `nixpkgs`. See #208242
