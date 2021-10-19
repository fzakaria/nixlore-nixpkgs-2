From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/49] Generate tiny compiled binary for wrapping executables
Date: Tue, 19 Oct 2021 14:26:21 +0000
Message-ID: <124556.rc731926428@nixpkgs.nixlore.dev>
In-Reply-To: <124556.rc731924150@nixpkgs.nixlore.dev>
References: <124556@nixpkgs.nixlore.dev> <124556.rc731924150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124556#discussion_r731926428
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/stdenv/stdenv.chapter.md b/doc/stdenv/stdenv.chapter.md
> @@ -865,7 +873,13 @@ someVar=$(stripHash $name)
> [...]
>  Convenience function for `makeWrapper` that automatically creates a sane wrapper file. It takes all the same arguments as `makeWrapper`, except for `--argv0`.
> 
> -It cannot be applied multiple times, since it will overwrite the wrapper file.
> +It cannot be applied multiple times, since it will overwrite the wrapper file and you will end up with double wrapping.
> +
> +### `wrapProgramBinary` \<executable\> \<makeBinaryWrapperArgs\> {#fun-wrapProgramBinary}
> +
> +Convenience function for `makeWrapperBinary` that automatically creates a sane wrapper file. It takes all the same arguments as `makeBinaryWrapper`, except for `--argv0`.

> Rather than being "sane" which is subjective and weird, isn't the main difference that it replaces the executable?

I agree. I pretty much copy pasted the explanation for `wrapProgram`. We can edit both explanations to exclude the word "sane" and point out this main difference.
