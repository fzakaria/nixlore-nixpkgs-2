From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tiled: 1.8.4 > 1.9.2
Date: Mon, 29 Aug 2022 19:54:38 +0000
Message-ID: <188839.rc957739753@nixpkgs.nixlore.dev>
In-Reply-To: <188839.patch.49c592267546@nixpkgs.nixlore.dev>
References: <188839@nixpkgs.nixlore.dev> <188839.patch.49c592267546@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188839#discussion_r957739753
X-GitHub-Login: SuperSandro2000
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

I am not sure this will work correct with buildInputs set like this. Can you try building it with strictDeps set to true? If that fails cross compilation wouldn't work.
