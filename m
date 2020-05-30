From: "tcbravo" <tcbravo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ashuffle: init at version 3.4.0
Date: Sat, 30 May 2020 09:40:19 +0000
Message-ID: <89186.rc432827075@nixpkgs.nixlore.dev>
In-Reply-To: <89186.rc432771869@nixpkgs.nixlore.dev>
References: <89186@nixpkgs.nixlore.dev> <89186.rc432771869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89186#discussion_r432827075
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

Meson spits out some configuration, and then it blows up with:

```
|Executing subproject absl method cmake
|
|Did not find CMake 'cmake'
|Found CMake: NO

meson.build:37:4: ERROR: Unable to find CMake
```

So it's a submodule dependency that needs `cmake` to build.
