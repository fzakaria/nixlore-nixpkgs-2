From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/49] Generate tiny compiled binary for wrapping executables
Date: Wed, 01 Dec 2021 22:50:26 +0000
Message-ID: <124556.rc760631112@nixpkgs.nixlore.dev>
In-Reply-To: <124556.patch.d5e028a441dd@nixpkgs.nixlore.dev>
References: <124556@nixpkgs.nixlore.dev> <124556.patch.d5e028a441dd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124556#discussion_r760631112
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

this is just an idea, feel free to totally ignore: what if instead of the code it'd print the makeCWrapper arguments? those are a lot more concise, and if anything fails we have enough information in the error outputs to make sense of them.
