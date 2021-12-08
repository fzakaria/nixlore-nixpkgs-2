From: "blitz" <blitz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/49] Generate tiny compiled binary for wrapping executables
Date: Wed, 08 Dec 2021 11:00:12 +0000
Message-ID: <124556.rc764761522@nixpkgs.nixlore.dev>
In-Reply-To: <124556.patch.ceffea674d8d@nixpkgs.nixlore.dev>
References: <124556@nixpkgs.nixlore.dev> <124556.patch.ceffea674d8d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124556#discussion_r764761522
X-GitHub-Login: blitz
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

nit: This sounds like it wraps a program binary, which I find a pretty confusing name. What about `binaryWrapProgram`?
