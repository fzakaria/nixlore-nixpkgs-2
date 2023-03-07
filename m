From: "berberman" <berberman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pandoc: remove reference to warp
Date: Tue, 07 Mar 2023 19:41:27 +0000
Message-ID: <219931.rc1128471570@nixpkgs.nixlore.dev>
In-Reply-To: <219931.rc1127622204@nixpkgs.nixlore.dev>
References: <219931@nixpkgs.nixlore.dev> <219931.rc1127622204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219931#discussion_r1128471570
X-GitHub-Login: berberman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/pandoc/default.nix b/pkgs/development/tools/pandoc/default.nix
> @@ -13,6 +13,9 @@ in
>        remove-references-to \
>          -t ${haskellPackages.pandoc-types} \
>          $out/bin/pandoc
> +      remove-references-to \
> +        -t ${haskellPackages.warp} \
> +        $out/bin/pandoc

By using `justStaticExecutables foo`,  the compiled executable shouldn't refer to any Haskell libraries and documentation. However, this is not always the case when the dependency has `Paths_` module - `bindir`, `datadir`, and `libdir` which contain the path to that Haskell library will still appear in the executable (https://github.com/NixOS/nixpkgs/issues/34376#issuecomment-375745951). Most Haskell programs only use `Paths_foo.version` for getting its version at runtime, while not using those directories, so it's safe to remove the reference to the Haskell library. And this is exactly the case of `warp`:

```haskell
Network/Wai/Handler/Warp/Settings.hs
21:import qualified Paths_warp
195:    , settingsServerName = C8.pack $ "Warp/" ++ showVersion Paths_warp.version

Network/Wai/Handler/Warp/Response.hs
34:import qualified Paths_warp
409:warpVersion = showVersion Paths_warp.version
```
