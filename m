From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] meson.setupHook: prefer meson commands over ninja
Date: Tue, 31 Jan 2023 22:05:36 +0000
Message-ID: <213845.rc1092531469@nixpkgs.nixlore.dev>
In-Reply-To: <213845.rc1092479035@nixpkgs.nixlore.dev>
References: <213845@nixpkgs.nixlore.dev> <213845.rc1092479035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213845#discussion_r1092531469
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

That's a very good point.  When I was originally thinking about this, I assumed that the `dontUseNinjaBuild` etc. checks wouldn't happen until their respective phases, so setting them immediately in the meson hook would always run first, regardless of ordering.  But that's not actually how it works, so I'm not sure what to do here.  Any ideas?
