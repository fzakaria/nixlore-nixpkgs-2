From: "lovesegfault" <lovesegfault@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] river: make XWayland support optional
Date: Thu, 27 Jan 2022 23:36:34 +0000
Message-ID: <157002.rc794088593@nixpkgs.nixlore.dev>
In-Reply-To: <157002.patch.9bdb7643f479@nixpkgs.nixlore.dev>
References: <157002@nixpkgs.nixlore.dev> <157002.patch.9bdb7643f479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157002#discussion_r794088593
X-GitHub-Login: lovesegfault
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

This is kind of annoying to read as-is IMHO, I would opt for something like this:

```Nix
{
  zigFlags = [
    "-Drelease-safe"
    "-Dcpu=baseline"
    "-Dman-pages"
    "--prefix=${placeholder "out"}"
  ] ++ optional xwaylandSupport "-Dxwayland";

  buildPhase = ''
    runHook preBuild
    zig build ${toString zigFlags}
    runHook postBuild
  '';

  installPhase = ''
    runHook preInstall
    zig install ${toString zigFlags}
    runHook postInstall
  '';
}
```

Double check that separating the build and install steps like I did will work, I'm not familiar with Zig's build system :)
