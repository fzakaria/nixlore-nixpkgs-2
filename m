From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nushell: add checkPhase without --target which causes failing tests
Date: Sun, 28 Jun 2020 16:17:57 +0000
Message-ID: <90714.rc446669556@nixpkgs.nixlore.dev>
In-Reply-To: <90714.rc443021877@nixpkgs.nixlore.dev>
References: <90714@nixpkgs.nixlore.dev> <90714.rc443021877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90714#discussion_r446669556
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

Yes, LGTM. Sorry, forgot about it.
