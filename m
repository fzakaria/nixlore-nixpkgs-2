From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildNpmPackage: init
Date: Sat, 03 Sep 2022 02:22:48 +0000
Message-ID: <189539.rc962088417@nixpkgs.nixlore.dev>
In-Reply-To: <189539.patch.c95adb6a5b38@nixpkgs.nixlore.dev>
References: <189539@nixpkgs.nixlore.dev> <189539.patch.c95adb6a5b38@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189539#discussion_r962088417
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/node/build-npm-package/default.nix b/pkgs/build-support/node/build-npm-package/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +  inherit npmDeps;
> +
> +  nativeBuildInputs = nativeBuildInputs ++ [ npmConfigHook npmBuildHook npmInstallHook ];
> +  buildInputs = buildInputs ++ [ nodejs ];
> +
> +  strictDeps = true;
> +
> +  passthru = { inherit npmDeps; } // (args.passthru or { }); # TODO: why args.passthru or instead of aliasing it above like the others?

I saw this in [`buildRustPackage`](https://github.com/NixOS/nixpkgs/blob/3ac8876ca335877e9d557aec2d8dd1923ee5bbab/pkgs/build-support/rust/build-rust-package/default.nix#L153), and nothing stands out.

To clarify, I mean why this isn't done:
```nix
{ passthru ? { } }: { passthru = { inherit npmDeps; } // (passthru or { }); }
```

`buildRustPackage` doesn't use a recursive set -- maybe it did at some point and this is a leftover from that?
