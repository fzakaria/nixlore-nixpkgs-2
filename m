From: "alexarice" <alexarice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ashuffle: init at version 3.4.0
Date: Fri, 29 May 2020 23:20:38 +0000
Message-ID: <89186.rc432779494@nixpkgs.nixlore.dev>
In-Reply-To: <89186.rc432771869@nixpkgs.nixlore.dev>
References: <89186@nixpkgs.nixlore.dev> <89186.rc432771869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89186#discussion_r432779494
X-GitHub-Login: alexarice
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

as a general rule `nativeBuildInputs` are needed at build time and `buildInputs` are needed when the program actually runs. This should only make a difference when cross compiling though. Is `cmake` actually needed? I expect when you move `cmake` to `nativeBuildInputs` it triggers its build hook (which probably breaks stuff)
