From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] autoPatchelfHook: more precise dependency ignorance
Date: Mon, 11 Apr 2022 01:32:08 +0000
Message-ID: <167397.rc846888112@nixpkgs.nixlore.dev>
In-Reply-To: <167397.rc844266122@nixpkgs.nixlore.dev>
References: <167397@nixpkgs.nixlore.dev> <167397.rc844266122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167397#discussion_r846888112
X-GitHub-Login: samuela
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

Fixed in https://github.com/NixOS/nixpkgs/pull/167397/commits/a7fc2f6392be849f811c0a3f29f559311dc695df
