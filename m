From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] samplebrain: init at 0.18.5
Date: Sun, 25 Sep 2022 14:07:06 +0000
Message-ID: <192883.rc979411913@nixpkgs.nixlore.dev>
In-Reply-To: <192883.patch.bc6bea7274ba@nixpkgs.nixlore.dev>
References: <192883@nixpkgs.nixlore.dev> <192883.patch.bc6bea7274ba@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192883#discussion_r979411913
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/samplebrain/default.nix b/pkgs/applications/audio/samplebrain/default.nix
> @@ -0,0 +1,56 @@
> [...]
> +  ];
> +  buildInputs = [
> +    fftw
> +    liblo
> +    libsndfile
> +    portaudio
> +    qtbase
> +  ];

```suggestion
  version = "0.18";

  src = fetchFromGitLab {
    owner = "then-try-this";
    repo = "samplebrain";
    rev = "${version}_release";
    sha256 = "sha256-k5VFaIo6XKv9n6OQNNDLVneKQDBZA4eFu0RNea9DpVM=";
  };

  nativeBuildInputs = [
    qmake
    wrapQtAppsHook
  ];

  buildInputs = [
    fftw
    liblo
    libsndfile
    portaudio
    qtbase
  ];

```
Having some empty lines makes the code more readable and less one giant text block.
