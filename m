From: "algorithmiker" <algorithmiker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] buildDartApplication: init
Date: Thu, 04 May 2023 04:13:41 +0000
Message-ID: <229770.rc1184524359@nixpkgs.nixlore.dev>
In-Reply-To: <229770.r1412256659@nixpkgs.nixlore.dev>
References: <229770@nixpkgs.nixlore.dev> <229770.r1412256659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229770#discussion_r1184524359
X-GitHub-Login: algorithmiker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/dart/build-dart-package/hooks/dart-build-hook.sh b/pkgs/build-support/dart/build-dart-package/hooks/dart-build-hook.sh
> @@ -0,0 +1,20 @@
> [...]
> +
> +dartBuildHook() {
> +    echo "Executing dartBuildHook"
> +
> +    runHook preBuild
> +
> +    while IFS=" " read -ra bin; do
> +        eval "${compileScript}" "bin/${bin[1]:-${bin[0]}}.dart" -o "bin/${bin[0]}" \

please comment this part a little bit
