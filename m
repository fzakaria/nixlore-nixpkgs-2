From: "layus" <layus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] autoPatchelfHook: more precise dependency ignorance
Date: Wed, 06 Apr 2022 18:34:01 +0000
Message-ID: <167397.rc844266122@nixpkgs.nixlore.dev>
In-Reply-To: <167397.patch.a7fc2f6392be@nixpkgs.nixlore.dev>
References: <167397@nixpkgs.nixlore.dev> <167397.patch.a7fc2f6392be@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167397#discussion_r844266122
X-GitHub-Login: layus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/setup-hooks/auto-patchelf.sh b/pkgs/build-support/setup-hooks/auto-patchelf.sh
> @@ -56,7 +56,7 @@ autoPatchelf() {
>      local runtimeDependenciesArray=($runtimeDependencies)
>      @pythonInterpreter@ @autoPatchelfScript@                            \
>          ${norecurse:+--no-recurse}                                      \
> -        ${autoPatchelfIgnoreMissingDeps:+--ignore-missing}              \
> +        --ignore-missing "${autoPatchelfIgnoreMissingDeps[@]}"          \

This is about the right place to also support `autoPatchelfIgnoreMissingDeps = true` format, for backward compatibility. We may have some code out there that relies on that feature. Not supporting booleans is a breaking change, and addinc some code to handle `true -> [ '*' ]` and `false -> [ ]` is a small price to pay.
