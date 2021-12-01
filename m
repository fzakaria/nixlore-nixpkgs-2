From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/49] Generate tiny compiled binary for wrapping executables
Date: Wed, 01 Dec 2021 22:47:34 +0000
Message-ID: <124556.rc760629549@nixpkgs.nixlore.dev>
In-Reply-To: <124556.patch.d5e028a441dd@nixpkgs.nixlore.dev>
References: <124556@nixpkgs.nixlore.dev> <124556.patch.d5e028a441dd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124556#discussion_r760629549
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/setup-hooks/make-binary-wrapper.sh b/pkgs/build-support/setup-hooks/make-binary-wrapper.sh
> @@ -0,0 +1,274 @@
> [...]
> +# --prefix          ENV SEP VAL   : suffix/prefix ENV with VAL, separated by SEP
> +# --suffix
> +
> +# To troubleshoot a binary wrapper after you compiled it,
> +# use the `strings` command or open the binary file in a text editor.
> +makeBinaryWrapper() {
> +    assertExecutable "$1"
> +    makeDocumentedCWrapper "$1" "${@:3}" | gcc -Os -x c -o "$2" -

didn't notice this the first time around, but that seems like a fishy way to get the compiler. using `cc` should also work when using clang without needing to invoke compatibility hacks at the stdenv.cc level.
