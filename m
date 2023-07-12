From: "apfelkuchen6" <apfelkuchen6@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] texlive: generate bin containers from tlpdb
Date: Wed, 12 Jul 2023 21:55:19 +0000
Message-ID: <225503.rc1261762274@nixpkgs.nixlore.dev>
In-Reply-To: <225503.patch.5ecc48b8fffc@nixpkgs.nixlore.dev>
References: <225503@nixpkgs.nixlore.dev> <225503.patch.5ecc48b8fffc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225503#discussion_r1261762274
X-GitHub-Login: apfelkuchen6
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/typesetting/tex/texlive/make-bin-containers.sh b/pkgs/tools/typesetting/tex/texlive/make-bin-containers.sh
> @@ -0,0 +1,62 @@
> [...]
> +loadables="${loadables%/bin/bash}/lib/bash"
> +enable -f "$loadables/realpath" realpath
> +mkdir -p "$out/bin"
> +
> +# find interpreters
> +export interpPerl="$(command -v perl)"
> +export interpJava="$(command -v java || :)"
> +export interpWish="$(command -v wish || :)"

```suggestion
export interpPerl="$(PATH="$HOST_PATH" command -v perl)"
export interpJava="$(PATH="$HOST_PATH" command -v java || :)"
export interpWish="$(PATH="$HOST_PATH" command -v wish || :)"
```

When using `strictDeps`  or when cross-compiling, the `buildInputs` populate `HOST_PATH` and the `nativeBuildInputs` populate `PATH`. 

(yes, I'm still dreaming of having some cross support  for texlive, and the upcoming format containers prepared in this PR should get us pretty close. The format containers that cannot be  dumpshared (for example because they contain machine-specific lua bytecode for example) could be excluded when combining and generated on first use)
