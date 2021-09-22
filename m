From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bespokesynth: init at 1.0.0
Date: Wed, 22 Sep 2021 21:49:13 +0000
Message-ID: <138859.rc714335664@nixpkgs.nixlore.dev>
In-Reply-To: <138859.patch.d06d273721d3@nixpkgs.nixlore.dev>
References: <138859@nixpkgs.nixlore.dev> <138859.patch.d06d273721d3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138859#discussion_r714335664
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/bespokesynth/default.nix b/pkgs/applications/audio/bespokesynth/default.nix
> @@ -0,0 +1,109 @@
> [...]
> +
> +  configurePhase = ''
> +    runHook preConfigure
> +
> +    export HOME=$(mktemp -d)
> +    ${xvfb-run}/bin/xvfb-run sh -e <<EOF
> +      ${projucer}/bin/Projucer --set-global-search-path linux defaultJuceModulePath ${projucer.src}/modules
> +      ${projucer}/bin/Projucer --resave BespokeSynth.jucer

```suggestion
    xvfb-run sh -e <<EOF
      ${projucer}/bin/Projucer --set-global-search-path linux defaultJuceModulePath ${projucer.src}/modules
      ${projucer}/bin/Projucer --resave BespokeSynth.jucer
```
Please add xvfb-run to nativeBuildInputs.
