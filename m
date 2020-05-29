From: "tcbravo" <tcbravo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ashuffle: init at version 3.4.0
Date: Fri, 29 May 2020 23:50:04 +0000
Message-ID: <89186.rc432785238@nixpkgs.nixlore.dev>
In-Reply-To: <89186.rc432771869@nixpkgs.nixlore.dev>
References: <89186@nixpkgs.nixlore.dev> <89186.rc432771869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89186#discussion_r432785238
X-GitHub-Login: tcbravo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/ashuffle/default.nix b/pkgs/applications/audio/ashuffle/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +    url = "https://github.com/joshkunz/ashuffle";
> +    deepClone = true;
> +    rev = "v${version}";
> +    sha256 = "1k295fhhjq9n6ag605qzgxpfrr0h0xi9aggph3cy5s5i81pg7c92";
> +  };
> +
> +  nativeBuildInputs = [ pkg-config meson ];
> +  buildInputs = [ cmake git mpd_clientlib ninja ];

`nix-build -A ashuffle` fails when `cmake` is completely absent, or when it is in `nativeBuildInputs`. It only passes when `cmake` is present in `buildInputs`.
