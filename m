From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] meson.setupHook: prefer meson commands over ninja
Date: Tue, 31 Jan 2023 22:19:55 +0000
Message-ID: <213845.rc1092542339@nixpkgs.nixlore.dev>
In-Reply-To: <213845.rc1092479035@nixpkgs.nixlore.dev>
References: <213845@nixpkgs.nixlore.dev> <213845.rc1092479035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213845#discussion_r1092542339
X-GitHub-Login: jtojnar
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

Yeah, I do not see many other options. It is still better than [what we do in g-i setup hook](https://github.com/NixOS/nixpkgs/blob/d19f38fda982d507684b65efcb00e4b143597843/pkgs/development/libraries/gobject-introspection/setup-hook.sh#L21-L28).
