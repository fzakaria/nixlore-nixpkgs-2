From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tiled: 1.8.4 > 1.9.2
Date: Tue, 20 Sep 2022 10:26:31 +0000
Message-ID: <188839.rc975174765@nixpkgs.nixlore.dev>
In-Reply-To: <188839.rc957739753@nixpkgs.nixlore.dev>
References: <188839@nixpkgs.nixlore.dev> <188839.rc957739753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188839#discussion_r975174765
X-GitHub-Login: jtojnar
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

It is not clear to me where does `env` come from but it probably will not work. Why do you need it as opposed to adding the dependencies to inputs directly? Does keeping `qmake` in `nativeBuildInputs` not work – will qbs not use `qmake` from `PATH` by default?
