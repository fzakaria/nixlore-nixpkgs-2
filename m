From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nushell: add checkPhase without --target which causes failing tests
Date: Fri, 19 Jun 2020 21:07:22 +0000
Message-ID: <90714.rc443044501@nixpkgs.nixlore.dev>
In-Reply-To: <90714.rc443021877@nixpkgs.nixlore.dev>
References: <90714@nixpkgs.nixlore.dev> <90714.rc443021877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90714#discussion_r443044501
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/shells/nushell/default.nix b/pkgs/shells/nushell/default.nix
> @@ -39,6 +39,13 @@ rustPlatform.buildRustPackage rec {
> [...]
>    '';
>  
> +  checkPhase = ''
> +    runHook preCheck
> +    echo "Running cargo test"
> +    cargo test
> +    runHook postCheck
> +  '';

>  Maybe it has to do something with other things that are executed in the original checkPhase?
Errors like Can't run test No such file or directory (os error 2) seem to indicate that at least...

Hmm, those tests have probably certain expectations about the structure of the `target/` directory. Since we internally use `cargo --target`, the target-directory actually looks like `target/<arch>/debug/*`, the test probably fails since it expects `target/debug`.

Both options are fine according to cargo docs, but a lot of packages don't care for the first option.

Unless this can be easily fixed (with an upstream patch), this change is fine from my PoV.
