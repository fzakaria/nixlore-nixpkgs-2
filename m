From: "milahu" <milahu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] qt6: init at 6.2.0
Date: Mon, 06 Dec 2021 16:33:05 +0000
Message-ID: <141883.rc763172525@nixpkgs.nixlore.dev>
In-Reply-To: <141883.patch.2f93785cbadb@nixpkgs.nixlore.dev>
References: <141883@nixpkgs.nixlore.dev> <141883.patch.2f93785cbadb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141883#discussion_r763172525
X-GitHub-Login: milahu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/qt-6/hooks/qmake-hook.sh b/pkgs/development/libraries/qt-6/hooks/qmake-hook.sh
> @@ -0,0 +1,46 @@
> [...]
> +prePhases+=" qmakePrePhase"
> +
> +qmakeConfigurePhase() {
> +    runHook preConfigure
> +
> +    echo "QMAKEPATH=$QMAKEPATH"
> +    echo qmake "${qmakeFlags[@]}"
> +    qmake "${qmakeFlags[@]}"

todo: run `qmake -qtconf /path/to/qt.conf` with a dynamic `qt.conf` file,
generated from `buildInputs`

some apps dont need qtdeclarative, which is a huge dependency

when qtdeclarative is needed, we must add this to qt.conf

```
Qml2Imports = ${qt6.qtdeclarative}/qml
```

see a562e71 and dcc58a5
