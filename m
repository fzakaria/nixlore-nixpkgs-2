From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] craftos-pc: add basic tests
Date: Fri, 19 May 2023 16:34:34 +0000
Message-ID: <232159.rc1199159420@nixpkgs.nixlore.dev>
In-Reply-To: <232159.patch.9cdeb84cd97c@nixpkgs.nixlore.dev>
References: <232159@nixpkgs.nixlore.dev> <232159.patch.9cdeb84cd97c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232159#discussion_r1199159420
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/emulators/craftos-pc/default.nix b/pkgs/applications/emulators/craftos-pc/default.nix
> @@ -59,6 +60,13 @@ stdenv.mkDerivation rec {
> [...]
>    '';
>  
> +  passthru.tests = {
> +    eval-hello-world = callPackage ./test-eval-hello-world { };
> +    eval-periphemu = callPackage ./test-eval-periphemu { };
> +  };
> +
> +  doCheck = true;

Are there tests in the package? doCheck does not influence passthru.tests
