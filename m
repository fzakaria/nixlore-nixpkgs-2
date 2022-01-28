From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] river: make XWayland support optional
Date: Fri, 28 Jan 2022 10:44:32 +0000
Message-ID: <157002.rc794392367@nixpkgs.nixlore.dev>
In-Reply-To: <157002.rc794088593@nixpkgs.nixlore.dev>
References: <157002@nixpkgs.nixlore.dev> <157002.rc794088593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157002#discussion_r794392367
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/window-managers/river/default.nix b/pkgs/applications/window-managers/river/default.nix
> @@ -51,7 +50,9 @@ stdenv.mkDerivation rec {
>  
>    installPhase = ''
>      runHook preInstall
> -    zig build -Drelease-safe -Dcpu=baseline -Dxwayland -Dman-pages --prefix $out install
> +    zig build -Drelease-safe -Dcpu=baseline ${
> +      lib.optionalString xwaylandSupport "-Dxwayland"
> +      } -Dman-pages --prefix $out install

Instead of custom cooking this in every package that uses zig to build something we should introduce this into a hook which zig adds when it is added to nativeBuildInputs. Something for another PR and unrelated.
