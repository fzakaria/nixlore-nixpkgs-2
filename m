From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] obb: init at 0.0.1
Date: Tue, 04 Jan 2022 22:26:12 +0000
Message-ID: <153496.rc778428408@nixpkgs.nixlore.dev>
In-Reply-To: <153496.patch.3951393fe99d@nixpkgs.nixlore.dev>
References: <153496@nixpkgs.nixlore.dev> <153496.patch.3951393fe99d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153496#discussion_r778428408
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/clojure/obb.nix b/pkgs/development/interpreters/clojure/obb.nix
> @@ -0,0 +1,82 @@
> [...]
> +  '';
> +
> +  passthru.tests = {
> +    simple = runCommand "${pname}-test" {} ''
> +      [ $(${obb}/bin/obb -e '(+ 1 2)') = '3' ]
> +      touch $out
> +    '';
> +  };

I think it is better to use `installCheckPhase` instead:

```suggestion
  doInstallCheck = true;
  installCheckPhase = ''
    [ $($out/bin/obb -e '(+ 1 2)' = '3' ]
  '';
```

This way, you don't need to have the derivation depending on itself.
