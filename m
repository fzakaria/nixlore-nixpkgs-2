From: "alexarice" <alexarice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ashuffle: init at version 3.4.0
Date: Fri, 29 May 2020 22:46:47 +0000
Message-ID: <89186.rc432771869@nixpkgs.nixlore.dev>
In-Reply-To: <89186.patch.559a45c128b6@nixpkgs.nixlore.dev>
References: <89186@nixpkgs.nixlore.dev> <89186.patch.559a45c128b6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89186#discussion_r432771869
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

ninja should likely be a `nativeBuildInput` as should `cmake`. As a side note it seems odd that this program uses both `cmake` and `meson`. Also `git` should probably be a `nativeBuildInput` if it is actually needed
