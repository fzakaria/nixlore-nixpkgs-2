From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] meson.setupHook: prefer meson commands over ninja
Date: Tue, 31 Jan 2023 22:10:06 +0000
Message-ID: <213845.rc1092534998@nixpkgs.nixlore.dev>
In-Reply-To: <213845.rc1092479035@nixpkgs.nixlore.dev>
References: <213845@nixpkgs.nixlore.dev> <213845.rc1092479035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213845#discussion_r1092534998
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/meson/setup-hook.sh b/pkgs/development/tools/build-managers/meson/setup-hook.sh
> @@ -31,7 +31,69 @@ mesonConfigurePhase() {
> [...]
> +}
> +
>  if [ -z "${dontUseMesonConfigure-}" -a -z "${configurePhase-}" ]; then
>      setOutputFlags=
>      configurePhase=mesonConfigurePhase
>  fi
> +
> +if [ -z "${dontUseMesonBuild-${dontUseMesonConfigure-}}" -a -z "${buildPhase-}" ]; then

I suppose one thing we could do would be to, in `mesonConfigurePhase`, do something like

```bash
if [[ $checkPhase = ninjaCheckPhase && -z $dontUseMesonCheck ]]; then
    checkPhase=mesonCheckPhase
fi
```

It doesn't feel as nice, but it would get around the ordering problem, and it wouldn't make it any more difficult to force the ninja version if you needed to because you'd still just `dontUseMesonCheck = true`.
