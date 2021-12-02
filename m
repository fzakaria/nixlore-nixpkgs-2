From: "bergkvist" <bergkvist@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/49] Generate tiny compiled binary for wrapping executables
Date: Thu, 02 Dec 2021 02:05:17 +0000
Message-ID: <124556.rc760708906@nixpkgs.nixlore.dev>
In-Reply-To: <124556.rc760628535@nixpkgs.nixlore.dev>
References: <124556@nixpkgs.nixlore.dev> <124556.rc760628535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124556#discussion_r760708906
X-GitHub-Login: bergkvist
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/stdenv/stdenv.chapter.md b/doc/stdenv/stdenv.chapter.md
> @@ -790,6 +790,14 @@ There’s many more kinds of arguments, they are documented in `nixpkgs/pkgs/bui
> 
>  `wrapProgram` is a convenience function you probably want to use most of the time.
> 
> +### `makeBinaryWrapper` \<executable\> \<wrapperfile\> \<args\> {#fun-makeBinaryWrapper}
> +
> +A setup-hook very similar to `makeWrapper`, only it creates a tiny _compiled_ wrapper executable, that can be used as a shebang interpreter. This is needed mostly on Darwin, where shebangs cannot point to scripts, [due to a limitation with the `execve`-syscall](https://stackoverflow.com/questions/67100831/macos-shebang-with-absolute-path-not-working). The arguments it accepts are  similar to those of `makeWrapper` and they are documented in `nixpkgs/pkgs/build-support/setup-hooks/make-binary-wrapper.sh`.

I'm a bit conflicted between `--set-workdir DIR` and `--chdir DIR` now. What do you think?

Some examples of `--run` in nixpkgs which would be hard to recreate in makeBinaryWrapper:

https://github.com/NixOS/nixpkgs/blob/971b383a28f4baee8ea3931af4840fa221929fd6/pkgs/development/libraries/gstreamer/core/default.nix#L99 (changes environment inside --run)

https://github.com/NixOS/nixpkgs/blob/971b383a28f4baee8ea3931af4840fa221929fd6/pkgs/tools/graphics/gnuplot/default.nix#L60
(sources a script to change the environment inside --run)

https://github.com/NixOS/nixpkgs/blob/971b383a28f4baee8ea3931af4840fa221929fd6/pkgs/tools/text/popfile/default.nix#L45
(changes environment inside --run in a way which depends on other environment variables)
