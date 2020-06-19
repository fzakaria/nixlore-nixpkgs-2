From: "Philipp-M" <Philipp-M@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nushell: add checkPhase without --target which causes failing tests
Date: Fri, 19 Jun 2020 20:07:32 +0000
Message-ID: <90714.rc443023794@nixpkgs.nixlore.dev>
In-Reply-To: <90714.rc443021877@nixpkgs.nixlore.dev>
References: <90714@nixpkgs.nixlore.dev> <90714.rc443021877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90714#discussion_r443023794
X-GitHub-Login: Philipp-M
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

Indeed I tried that, as I've seen it in other derivations using `buildRustPackage`, but the `checkPhase` did still fail.
