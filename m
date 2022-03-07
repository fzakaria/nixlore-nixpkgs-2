From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] weylus: build from source and fix desktop shortcut
Date: Mon, 07 Mar 2022 19:00:55 +0000
Message-ID: <161052.rc821012381@nixpkgs.nixlore.dev>
In-Reply-To: <161052.patch.72902b24f43c@nixpkgs.nixlore.dev>
References: <161052@nixpkgs.nixlore.dev> <161052.patch.72902b24f43c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161052#discussion_r821012381
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/weylus/default.nix b/pkgs/applications/graphics/weylus/default.nix
> @@ -1,71 +1,77 @@
> [...]
> -    runHook postInstall
> -  '';
> -
>    buildInputs = [
> -    libpng
> +    ffmpeg
> +    x264
> +  ] ++ lib.optionals stdenv.isLinux [

```suggestion
  ] ++ lib.optionals stdenv.isDarwin [
    ApplicationServices
    Carbon
    Cocoa
  ] ++ lib.optionals stdenv.isLinux [
```

and something like 

```nix
graphviz = callPackage ../tools/graphics/graphviz {
  inherit (darwin.apple_sdk.frameworks) ApplicationServices Carbon Cocoa;
};
```

in top-level.nix
