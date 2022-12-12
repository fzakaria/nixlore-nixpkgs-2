From: "bjorn" <bjorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tiled: 1.8.4 > 1.9.2
Date: Mon, 12 Dec 2022 10:54:45 +0000
Message-ID: <188839.rc1045677006@nixpkgs.nixlore.dev>
In-Reply-To: <188839.rc957739753@nixpkgs.nixlore.dev>
References: <188839@nixpkgs.nixlore.dev> <188839.rc957739753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188839#discussion_r1045677006
X-GitHub-Login: bjorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/tiled/default.nix b/pkgs/applications/editors/tiled/default.nix
> @@ -1,19 +1,61 @@
> [...]
> +  buildInputs = [ qtEnv ];
> +
> +  outputs = [ "out" "dev" ];
> +
> +  configurePhase = ''
> +    runHook preConfigure
> +
> +    qbs setup-qt --settings-dir . ${qtEnv}/bin/qmake qtenv

@muscaln Note that these errors are from `distribute.qbs`, which is a file maintained as part of Tiled and may not indicate an issue with Qbs. The file is also not built by default and not actually relevant when compiling or installing Tiled, so I'm not sure why those warnings show up (do they cause the build to fail?). `distribute.qbs` is only relevant when building a binary .zip release of Tiled.

Thanks a lot for updating the Tiled package, btw, especially dealing with the qmake to Qbs transition!
