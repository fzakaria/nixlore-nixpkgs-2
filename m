From: "Philipp-M" <Philipp-M@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nushell: add checkPhase without --target which causes failing tests
Date: Fri, 19 Jun 2020 20:20:31 +0000
Message-ID: <90714.rc443028167@nixpkgs.nixlore.dev>
In-Reply-To: <90714.rc443021877@nixpkgs.nixlore.dev>
References: <90714@nixpkgs.nixlore.dev> <90714.rc443021877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90714#discussion_r443028167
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

The same as without `checkType` set and without the custom `checkPhase`, here is a pastebin, when I use `checkPhase = "debug";` instead in the derivation:
https://pastebin.com/yRjpS2Fz

I tried a few different things, and the only thing that seemed to help, was, what is currently in the PR (but as I'm still relatively new to nix/nixpkgs, I'm not 100% sure what I'm doing).
Maybe it has to do something with other things that are executed in the original `checkPhase`?
Errors like `Can't run test No such file or directory (os error 2)` seem to indicate that at least...
