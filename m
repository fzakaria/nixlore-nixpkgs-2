From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wezterm: initial package
Date: Tue, 24 Nov 2020 18:36:26 +0000
Message-ID: <104704.rc529795770@nixpkgs.nixlore.dev>
In-Reply-To: <104704.patch.9957c0e18aba@nixpkgs.nixlore.dev>
References: <104704@nixpkgs.nixlore.dev> <104704.patch.9957c0e18aba@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104704#discussion_r529795770
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/terminal-emulators/wezterm/default.nix b/pkgs/applications/terminal-emulators/wezterm/default.nix
> @@ -0,0 +1,87 @@
> [...]
> +  ];
> +
> +  buildInputs = runtimeDeps;
> +
> +  installPhase = ''
> +    for artifact in wezterm wezterm-gui wezterm-mux-server strip-ansi-escapes; do
> +      patchelf --set-rpath "${lib.makeLibraryPath runtimeDeps}" $releaseDir/$artifact
> +      install -D $releaseDir/$artifact $out/bin/$artifact

```suggestion
      install -D $releaseDir/$artifact -t $out/bin
```
