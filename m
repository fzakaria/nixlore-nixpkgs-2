From: "wchresta" <wchresta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] idris2: Enable --install, bugfixes
Date: Thu, 20 Aug 2020 01:55:21 +0000
Message-ID: <95776.rc473528259@nixpkgs.nixlore.dev>
In-Reply-To: <95776.rc473508292@nixpkgs.nixlore.dev>
References: <95776@nixpkgs.nixlore.dev> <95776.rc473508292@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95776#discussion_r473528259
X-GitHub-Login: wchresta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/idris2/default.nix b/pkgs/development/compilers/idris2/default.nix
> @@ -30,9 +35,39 @@ stdenv.mkDerivation rec {
> [...]
> +    additionalIdris2Paths = builtins.concatStringsSep ":" packagePaths;
> +  in ''
> +    # Remove existing idris2 wrapper that sets incorrect LD_LIBRARY_PATH
> +    rm $out/bin/idris2
> +    # Move actual idris2 binary
> +    mv $out/bin/idris2_app/idris2.so $out/bin/idris2
> +
> +    # Remove idris2_app contents

Yes, this comment could be better. Will improve it, thanks :)

(The actual reason is because it doesn't contain anything that's not contained in `lib` or is not useful for us)
