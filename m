From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildNpmPackage: init
Date: Mon, 05 Sep 2022 19:30:58 +0000
Message-ID: <189539.rc963102025@nixpkgs.nixlore.dev>
In-Reply-To: <189539.rc962184680@nixpkgs.nixlore.dev>
References: <189539@nixpkgs.nixlore.dev> <189539.rc962184680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189539#discussion_r963102025
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/node/build-npm-package/hooks/npm-config-hook.sh b/pkgs/build-support/node/build-npm-package/hooks/npm-config-hook.sh
> @@ -0,0 +1,80 @@
> [...]
> +    done < <(python3 @getDepsScript@)
> +
> +    runHook postConfigure
> +
> +    echo "Finished npmSetupHook"
> +}
> +
> +configurePhase=npmSetupHook

> Can't hurt to have a mechanism to disable these when using `buildNpmPackage`

To be clear, what I mean is that all of these should be disabled if a custom phase is already set -- having `dont` options is useless as long as those conditionals exist.
