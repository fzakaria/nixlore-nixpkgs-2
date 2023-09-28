From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixpkgs manual: add an alternative example in stdenv-separateDebugInfo
Date: Thu, 28 Sep 2023 17:29:15 +0000
Message-ID: <257861.rc1340471188@nixpkgs.nixlore.dev>
In-Reply-To: <257861.rc1340458490@nixpkgs.nixlore.dev>
References: <257861@nixpkgs.nixlore.dev> <257861.rc1340458490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257861#discussion_r1340471188
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/stdenv/stdenv.chapter.md b/doc/stdenv/stdenv.chapter.md
> @@ -991,13 +991,45 @@ Hook executed at the end of the fixup phase.
> [...]
> +      pkgs.socat
> +    ];
> +
> +    shellHook = ''
> +      ${pkgs.lib.getBin pkgs.gdb}/bin/gdb ${pkgs.lib.getBin pkgs.socat}/bin/socat
> +    '';
> +  }
> +```

We may want to add some explanation to this, linking to the relevant concepts. It's quite likely someone will want to do debugging before they know all the details about Nixpkgs, so they could navigate from here:

```
This setup works as follows:
- Add [overlays] to the package set, since debug symbols are disabled for `ncurses` and `readline` by default.
- Create a derivation to combine all required debug symbols under one path with [`symlinkJoin`].
- Set the environment variable `NIX_DEBUG_INFO_DIRS` in the shell. Nixpkgs patches `gdb` to use it for looking up debug symbols.
- Run `gdb` on the `socat` binary on shell startup in the [`shellHook`]. Here we use [`lib.getBin`] to ensure that the correct derivation output is selected rather than the default one.
```
