From: "pasqui23" <pasqui23@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] itch: open binary directly
Date: Thu, 02 Jun 2022 12:31:08 +0000
Message-ID: <173613.rc887897349@nixpkgs.nixlore.dev>
In-Reply-To: <173613.patch.deabb657a28f@nixpkgs.nixlore.dev>
References: <173613@nixpkgs.nixlore.dev> <173613.patch.deabb657a28f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173613#discussion_r887897349
X-GitHub-Login: pasqui23
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/itch/default.nix b/pkgs/games/itch/default.nix
> @@ -33,23 +56,35 @@ stdenvNoCC.mkDerivation rec{
> [...]
> -    for icon in release/images/itch-icons/icon*.png
> +    install -Dm644 LICENSE -t "$out/share/licenses/$pkgname/"
> +    install -Dm644 LICENSES.chromium.html -t "$out/share/licenses/$pkgname/"
> +
> +    for icon in $icons/icon*.png
>      do
> -      iconsize="''${icon#release/images/itch-icons/icon}"
> +      iconsize="''${icon#${icons}/icon}"

```suggestion
      iconsize="''${icon#$icons/icon}"
```
