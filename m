From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] supercollider: add plugin support; supercolliderPlugins.sc3-plugins: init at 3.11.1
Date: Sat, 29 Jan 2022 03:07:08 +0000
Message-ID: <147011.rc794989938@nixpkgs.nixlore.dev>
In-Reply-To: <147011.patch.2b7ebac344bc@nixpkgs.nixlore.dev>
References: <147011@nixpkgs.nixlore.dev> <147011.patch.2b7ebac344bc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147011#discussion_r794989938
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/supercollider/default.nix b/pkgs/development/interpreters/supercollider/default.nix
> @@ -16,19 +16,47 @@ mkDerivation rec {
> [...]
> +  ];
> +
> +  nativeBuildInputs = [ cmake pkg-config qttools ];
> +
> +  buildInputs = [
> +    gcc libjack2 libsndfile fftw curl libXt qtbase qtwebengine qtwebsockets readline ]
> +      ++ lib.optional (!stdenv.isDarwin) alsa-lib
> +      ++ lib.optional useSCEL emacs;

```suggestion
  buildInputs = [ gcc libjack2 libsndfile fftw curl libXt qtbase qtwebengine qtwebsockets readline ]
    ++ lib.optional (!stdenv.isDarwin) alsa-lib
    ++ lib.optional useSCEL emacs;
```
