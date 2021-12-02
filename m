From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/49] Generate tiny compiled binary for wrapping executables
Date: Thu, 02 Dec 2021 02:31:19 +0000
Message-ID: <124556.rc760717898@nixpkgs.nixlore.dev>
In-Reply-To: <124556.rc760631112@nixpkgs.nixlore.dev>
References: <124556@nixpkgs.nixlore.dev> <124556.rc760631112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124556#discussion_r760717898
X-GitHub-Login: pennae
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

> That said, if someone actually needs to debug the output of makeCWrapper, it is an advantage if the code is as easy to read as possible.

as you've noted in your opening post, you can still get at the code by running `makeCWrapper`. perhaps the best way is in between, something like
```
# the C code for this wrapper binary can be recreated with
nix-shell -p makeBinaryWrapper --run '
  makeCWrapper <programName> \
    --argv0 <argv0> \
    ... etc ...
'
```
debugging the actual *wrapper* probably isn't a common operation, we *do* however inspect wrappers for what they do quite a lot.
