From: "imincik" <imincik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stdenv: improve build phases output
Date: Mon, 25 Sep 2023 20:34:37 +0000
Message-ID: <257229.rc1336361995@nixpkgs.nixlore.dev>
In-Reply-To: <257229.rc1336349086@nixpkgs.nixlore.dev>
References: <257229@nixpkgs.nixlore.dev> <257229.rc1336349086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257229#discussion_r1336361995
X-GitHub-Login: imincik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/setup.sh b/pkgs/stdenv/generic/setup.sh
> @@ -1558,6 +1549,7 @@ genericBuild() {
>              configurePhase ${preBuildPhases[*]:-} buildPhase checkPhase \
>              ${preInstallPhases[*]:-} installPhase ${preFixupPhases[*]:-} fixupPhase installCheckPhase \
>              ${preDistPhases[*]:-} distPhase ${postPhases[*]:-}";
> +        echo "phases: $(echo $phases | tr -s ' ')"

Actually, following works as well and looks better, but thanks for thinking about performance as well

With this change
```
echo "phases: $phases" | tr -s ' '
```
I get following output:
```
nix-build -A hello 2>&1 | grep "phases:"
phases: unpackPhase patchPhase updateAutotoolsGnuConfigScriptsPhase configurePhase buildPhase checkPhase installPhase fixupPhase installCheckPhase distPhase
```
