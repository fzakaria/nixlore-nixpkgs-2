From: "tfc" <tfc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/49] Generate tiny compiled binary for wrapping executables
Date: Thu, 09 Dec 2021 11:23:46 +0000
Message-ID: <124556.rc765696678@nixpkgs.nixlore.dev>
In-Reply-To: <124556.rc764761522@nixpkgs.nixlore.dev>
References: <124556@nixpkgs.nixlore.dev> <124556.rc764761522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124556#discussion_r765696678
X-GitHub-Login: tfc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/stdenv/stdenv.chapter.md b/doc/stdenv/stdenv.chapter.md
> @@ -863,9 +871,15 @@ someVar=$(stripHash $name)
> [...]
>  ### `wrapProgram` \<executable\> \<makeWrapperArgs\> {#fun-wrapProgram}
> 
> -Convenience function for `makeWrapper` that automatically creates a sane wrapper file. It takes all the same arguments as `makeWrapper`, except for `--argv0`.
> +Convenience function for `makeWrapper` that replaces `<\executable\>` with a wrapper that executes the original program. It takes all the same arguments as `makeWrapper`, except for `--argv0`.
> +
> +If you will apply it multiple times, it will overwrite the wrapper file and you will end up with double wrapping, which should be avoided.
> +
> +### `wrapProgramBinary` \<executable\> \<makeBinaryWrapperArgs\> {#fun-wrapProgramBinary}

i have just tested building and running some more involved applications with a drop-in like `makeWrapper = makeBinaryWrapper` in an overlay and this seems to work perfectly. (only takes some time because you're rebuilding the world afterward)
