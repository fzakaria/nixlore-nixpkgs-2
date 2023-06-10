From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] lm4tools: init at 0.1.3
Date: Sat, 10 Jun 2023 13:22:59 +0000
Message-ID: <175052.rc1225360312@nixpkgs.nixlore.dev>
In-Reply-To: <175052.patch.fe9e25a11aa7@nixpkgs.nixlore.dev>
References: <175052@nixpkgs.nixlore.dev> <175052.patch.fe9e25a11aa7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175052#discussion_r1225360312
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/embedded/lm4tools/default.nix b/pkgs/development/embedded/lm4tools/default.nix
> @@ -0,0 +1,114 @@
> [...]
> +  in lib.optionalAttrs emulatorAvailable {
> +    lm4flash = testers.testVersion {
> +      package = finalAttrs.finalPackage;
> +      command = prelude + "${emulator} ${binary}${extension} -V";
> +    };
> +  };
> +
> +  meta = with lib; rec {

Considering the extensive use of `with lib...` down here, I'd let go of this `with lib;`
