From: "bergkvist" <bergkvist@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/49] Generate tiny compiled binary for wrapping executables
Date: Thu, 02 Dec 2021 02:16:00 +0000
Message-ID: <124556.rc760712544@nixpkgs.nixlore.dev>
In-Reply-To: <124556.rc760631112@nixpkgs.nixlore.dev>
References: <124556@nixpkgs.nixlore.dev> <124556.rc760631112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124556#discussion_r760712544
X-GitHub-Login: bergkvist
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/setup-hooks/make-binary-wrapper.sh b/pkgs/build-support/setup-hooks/make-binary-wrapper.sh
> @@ -0,0 +1,274 @@
> [...]
> +# Generate source code for the wrapper in such a way that the wrapper source code
> +# will still be readable even after compilation
> +# makeDocumentedCWrapper EXECUTABLE ARGS
> +# ARGS: same as makeBinaryWrapper
> +makeDocumentedCWrapper() {
> +    local src docs
> +    src=$(makeCWrapper "$@")
> +    docs=$(documentationString "$src")

I've actually had this thought myself. Depends on whether people want to see what happens "under the hood" or if they prefer seeing the higher level description.

If someone is debugging the difference between makeWrapper and makeBinaryWrapper for their program - being able to see the C code would definitely be an advantage.

Switching to embedding inputs (arguments) instead of outputs (C-code) could certainly simplify the code generation quite a bit, by removing the need for uses_-flags. Making the code look tidy is less important if it is not embedded in the executable.

That said, if someone actually needs to debug the output of makeCWrapper, it is an advantage if the code is as easy to read as possible. So in that sense, there might still be an advantage to keep the code minimal/readable, even if it doesn't affect the binary size.

Another option is to embed both the C code and the input arguments to makeCWrapper - with the downside being slightly bigger binary files.
