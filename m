From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fix build for `openai-hs`
Date: Tue, 28 Mar 2023 22:22:31 +0000
Message-ID: <223590.rc1151208296@nixpkgs.nixlore.dev>
In-Reply-To: <223590.patch.58aec3d12a98@nixpkgs.nixlore.dev>
References: <223590@nixpkgs.nixlore.dev> <223590.patch.58aec3d12a98@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223590#discussion_r1151208296
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/hackage-packages.nix b/pkgs/development/haskell-modules/hackage-packages.nix
> @@ -210814,7 +210814,6 @@ self: {
>         description = "Unofficial OpenAI client";
>         license = lib.licenses.bsd3;
>         hydraPlatforms = lib.platforms.none;

```suggestion
```

You'll also need to remove this line, otherwise Hydra won't build the package.

You can also run `maintainers/scripts/haskell/regenerate-hackage-packages.sh` instead of modifying this file yourself.
