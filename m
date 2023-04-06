From: "uninsane" <uninsane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] browserpass: support cross compilation by only conditionally running tests
Date: Thu, 06 Apr 2023 10:39:49 +0000
Message-ID: <221310.rc1159626234@nixpkgs.nixlore.dev>
In-Reply-To: <221310.rc1139615373@nixpkgs.nixlore.dev>
References: <221310@nixpkgs.nixlore.dev> <221310.rc1139615373@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221310#discussion_r1159626234
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/browserpass/default.nix b/pkgs/tools/security/browserpass/default.nix
> @@ -32,7 +39,13 @@ buildGoModule rec {
> [...]
> -    make
> +    make browserpass
> +  '';
> +
> +  checkPhase = ''
> +    runHook preCheck
> +    make test
> +    runHook postCheck

TIL, thanks! since browserpass uses `buildGoModule` instead of `mkDerivation`, `buildFlags` doesn't work as desired (gets passed to `go build` instead of `make`), but i applied the `checkTarget = "test"` and added you as co-author :)
