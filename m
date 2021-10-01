From: "bergkvist" <bergkvist@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/49] Generate tiny compiled binary for wrapping executables
Date: Fri, 01 Oct 2021 13:33:05 +0000
Message-ID: <124556.rc720250832@nixpkgs.nixlore.dev>
In-Reply-To: <124556.rc719518808@nixpkgs.nixlore.dev>
References: <124556@nixpkgs.nixlore.dev> <124556.rc719518808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124556#discussion_r720250832
X-GitHub-Login: bergkvist
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/setup-hooks/make-binary-wrapper.sh b/pkgs/build-support/setup-hooks/make-binary-wrapper.sh
> @@ -0,0 +1,198 @@
> [...]
> +# Generate source code for the wrapper in such a way that the wrapper source code
> +# will still be readable even after compilation
> +# makeDocumentedCWrapper EXECUTABLE ARGS
> +# ARGS: same as makeBinaryWrapper
> +makeDocumentedCWrapper() {
> +    local src=$(makeCWrapper "$@")
> +    local docs=$(documentationString "$src")
> +    printf "%s\n" "$src"

So if I understand correctly, I should change
```bash
printf "%s\n" "$src"
```

to
```bash
printf '%s\n' "$src"
```

across the entire file?
