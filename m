From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc: document remove-references-to
Date: Fri, 18 Feb 2022 23:41:46 +0000
Message-ID: <159344.rc810402694@nixpkgs.nixlore.dev>
In-Reply-To: <159344.patch.f16a62bd63bb@nixpkgs.nixlore.dev>
References: <159344@nixpkgs.nixlore.dev> <159344.patch.f16a62bd63bb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/159344#discussion_r810402694
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/stdenv/stdenv.chapter.md b/doc/stdenv/stdenv.chapter.md
> @@ -818,6 +818,17 @@ There’s many more kinds of arguments, they are documented in `nixpkgs/pkgs/bui
> [...]
> +
> +Removes the references of the specified files to the specified store files. This is done without changing the size of the file by replacing the hash by `eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee`, and should work on compiled executables. This is meant to be used to remove the dependency of the output on inputs that are known to be unnecessary at runtime. Of course, reckless usage will break the patched programs.
> +To use this, add `removeReferencesTo` to `nativeBuildInputs`.
> +
> +As `remove-references-to` is an actual executable and not a shell function, it can be used with `find`.
> +Example removing all references to the compiler in the output:
> +```shell
> +find "$out" -type f -exec remove-references-to -t ${stdenv.cc} '{}' +

Maybe wrap it inside `postInstall` for more context?
