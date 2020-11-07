From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mlterm: darwin support
Date: Sat, 07 Nov 2020 16:51:22 +0000
Message-ID: <102226.rc519195774@nixpkgs.nixlore.dev>
In-Reply-To: <102226.patch.c6b47ff67838@nixpkgs.nixlore.dev>
References: <102226@nixpkgs.nixlore.dev> <102226.patch.c6b47ff67838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102226#discussion_r519195774
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/terminal-emulators/mlterm/default.nix b/pkgs/applications/terminal-emulators/mlterm/default.nix
> @@ -18,9 +19,25 @@ stdenv.mkDerivation rec {
> [...]
> +    libX11
> +    gdk-pixbuf.dev
> +    cairo
> +    libXft
> +    gtk3
> +    harfbuzz
> +    fribidi
> +  ] ++ lib.optional (!stdenv.isDarwin) [

this should be `optionals` since the second argument is a list
```suggestion
  ] ++ lib.optionals (!stdenv.isDarwin) [
```
