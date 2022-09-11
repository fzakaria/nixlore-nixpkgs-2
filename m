From: "muscaln" <muscaln@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tiled: 1.8.4 > 1.9.2
Date: Sun, 11 Sep 2022 16:12:57 +0000
Message-ID: <188839.rc967852636@nixpkgs.nixlore.dev>
In-Reply-To: <188839.rc957739753@nixpkgs.nixlore.dev>
References: <188839@nixpkgs.nixlore.dev> <188839.rc957739753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188839#discussion_r967852636
X-GitHub-Login: muscaln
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

Fixed the build. Sorry i didn't read the whole log. It was missing a few dependencies with strictDeps.
