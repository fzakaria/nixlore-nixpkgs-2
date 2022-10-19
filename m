From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rnnoise-plugin: 0.91 -> 1.03
Date: Wed, 19 Oct 2022 20:09:20 +0000
Message-ID: <195715.rc999889571@nixpkgs.nixlore.dev>
In-Reply-To: <195715.patch.dfcb1937b11c@nixpkgs.nixlore.dev>
References: <195715@nixpkgs.nixlore.dev> <195715.patch.dfcb1937b11c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195715#discussion_r999889571
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/rnnoise-plugin/default.nix b/pkgs/development/libraries/rnnoise-plugin/default.nix
> @@ -1,25 +1,67 @@
> [...]
> +      pcre
> +      xorg.libX11
> +      xorg.libXrandr
> +    ]
> +    ++ lib.optionals stdenv.isLinux [
> +      webkitgtk
> +    ]
> +    ++ lib.optionals stdenv.isDarwin [

```suggestion
  buildInputs = [
    freetype
    gtk3-x11
    pcre
    xorg.libX11
    xorg.libXrandr
  ] ++ lib.optionals stdenv.isLinux [
    webkitgtk
  ] ++ lib.optionals stdenv.isDarwin [
```
