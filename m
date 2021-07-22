From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Init bsnes hd
Date: Thu, 22 Jul 2021 11:41:50 +0000
Message-ID: <130166.rc674720399@nixpkgs.nixlore.dev>
In-Reply-To: <130166.patch.5ffb7c850046@nixpkgs.nixlore.dev>
References: <130166@nixpkgs.nixlore.dev> <130166.patch.5ffb7c850046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130166#discussion_r674720399
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/emulators/bsnes-hd/default.nix b/pkgs/misc/emulators/bsnes-hd/default.nix
> @@ -0,0 +1,71 @@
> [...]
> +
> +    # During `make install` on macos the Makefile wants to move the .app into
> +    # the current user's home directory. This patches the Makefile such that
> +    # the .app ends up in $(prefix)/Applications. The $(prefix) variable will
> +    # be set to $out, so this will result in the .app ending up in the
> +    # Applications directory in the current nix profile.
> +    ./macos-copy-app-to-prefix.patch
> +  ];

```suggestion
  patches = [
    # Replace invocation of `sips` with an equivalent invocation of `png2icns`
    # while assembling the .app directory hierarchy in the macos build. The
    # `sips` executable isn't in our environment during the build, but
    # `png2icns` is available by way of the dependency on libicns.
    ./macos-replace-sips-with-png2icns.patch

    # During `make install` on macos the Makefile wants to move the .app into
    # the current user's home directory. This patches the Makefile such that
    # the .app ends up in $(prefix)/Applications. The $(prefix) variable will
    # be set to $out, so this will result in the .app ending up in the
    # Applications directory in the current nix profile.
    ./macos-copy-app-to-prefix.patch
  ];
```
or do they break linux?
