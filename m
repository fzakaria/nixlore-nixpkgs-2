From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vimPlugins.gruvbox-nvim: init at 2021-04-23
Date: Sun, 25 Apr 2021 19:58:48 +0000
Message-ID: <120629.rc619868290@nixpkgs.nixlore.dev>
In-Reply-To: <120629.patch.85c333d358d1@nixpkgs.nixlore.dev>
References: <120629@nixpkgs.nixlore.dev> <120629.patch.85c333d358d1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120629#discussion_r619868290
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/vim-plugins/generated.nix b/pkgs/misc/vim-plugins/generated.nix
> @@ -5332,12 +5332,12 @@ let
> [...]
> +    version = "2021-04-25";
>      src = fetchFromGitHub {
>        owner = "liuchengxu";
>        repo = "vim-clap";
> -      rev = "8e13b23d69549c95d9c223ea5c2487d5dd9558f7";
> -      sha256 = "1biiq07dhrz9vhk0yg3zkkv3329nyla6lp8kavdzqrvqg0hsbr2j";
> +      rev = "1afdd263a862bae0641f565e3f2952e1c01cec43";
> +      sha256 = "0c2jrz02dsdykc3xxqw1yfnllmrpwzs6ygjqcclghw5mygfc3xcg";

looks like you need to update the `cargoSha256` in overrrides

```
builder for '/nix/store/jnav35qdfblsk868q0m3q1gdgvv1sg78-maple.drv' failed with exit code 1; last 10 log lines:

  ERROR: cargoSha256 is out of date

  Cargo.lock is not the same in maple-vendor.tar.gz

  To fix the issue:
  1. Use "0000000000000000000000000000000000000000000000000000" as the cargoSha256 value
  2. Build the derivation and wait for it to fail with a hash mismatch
  3. Copy the 'got: sha256:' value back into the cargoSha256 field
cannot build derivation '/nix/store/aybp3inz3gg64955pk3fb2jyv0qacyg6-vimplugin-vim-clap-2021-04-25.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/k2zykjrd15fb8pgxzp91jarzj0yrscki-env.drv': 1 dependencies couldn't be built
error: --- Error ------------------------------------------------------------------------------------------------------- nix
build of '/nix/store/k2zykjrd15fb8pgxzp91jarzj0yrscki-env.drv' failed
```
