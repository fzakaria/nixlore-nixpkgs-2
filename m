From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] factor-lang: Rewrite builder in preparation for 0.99
Date: Sun, 14 Nov 2021 20:50:27 +0000
Message-ID: <136921.rc748906989@nixpkgs.nixlore.dev>
In-Reply-To: <136921.patch.4f5daac94e7e@nixpkgs.nixlore.dev>
References: <136921@nixpkgs.nixlore.dev> <136921.patch.4f5daac94e7e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136921#discussion_r748906989
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/factor-lang/factor98.nix b/pkgs/development/compilers/factor-lang/factor98.nix
> @@ -0,0 +1,207 @@
> [...]
> +    ln -s $out/lib/factor/misc/fuel/*.el $out/share/emacs/site-lisp/
> +    runHook postInstall
> +  '';
> +
> +  passthru = {
> +    withLibs = wrapFactor;
> +    runtimeLibs = runtimeLibs;
> +    wrapFactorScript = wrapFactorSh;

Why not to rename `wrapFactorSh` to `wrapFactorScript` and inherit it inside passthru?

```suggestion
   inherit wrapFactorScript;
```
