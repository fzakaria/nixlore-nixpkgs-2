From: "Philipp-M" <Philipp-M@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nushell: add checkPhase without --target which causes failing tests
Date: Sat, 20 Jun 2020 08:37:12 +0000
Message-ID: <90714.rc443113718@nixpkgs.nixlore.dev>
In-Reply-To: <90714.rc443021877@nixpkgs.nixlore.dev>
References: <90714@nixpkgs.nixlore.dev> <90714.rc443021877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90714#discussion_r443113718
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

I've created an issue (https://github.com/nushell/nushell/issues/2021). Until this is fixed, I would also suggest merging this to unbreak master.
