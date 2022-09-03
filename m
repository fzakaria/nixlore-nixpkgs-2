From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildNpmPackage: init
Date: Sat, 03 Sep 2022 18:26:50 +0000
Message-ID: <189539.rc962189035@nixpkgs.nixlore.dev>
In-Reply-To: <189539.rc962184680@nixpkgs.nixlore.dev>
References: <189539@nixpkgs.nixlore.dev> <189539.rc962184680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189539#discussion_r962189035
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

This is the only phase that that wasn't added -- I'm not sure when you'd want to override this when using `buildNpmPackage` (and duplicate the effort in the phase), since it sets up everything, but for consistency I guess that makes sense?
