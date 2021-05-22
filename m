From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] octave.buildEnv: Handle better no packages situation
Date: Sat, 22 May 2021 07:17:24 +0000
Message-ID: <123984.rc637367439@nixpkgs.nixlore.dev>
In-Reply-To: <123984.patch.351187d8482a@nixpkgs.nixlore.dev>
References: <123984@nixpkgs.nixlore.dev> <123984.patch.351187d8482a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123984#discussion_r637367439
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/octave/build-env.nix b/pkgs/development/interpreters/octave/build-env.nix
> @@ -41,7 +41,7 @@ in buildEnv {
>        fi
>  
>        # Remove symlinks to the input tarballs, they aren't needed.
> -      rm $out/*.tar.gz
> +      ${lib.optionalString (extraLibs != []) "rm $out/*.tar.gz"}

We could have used `rm -f` as well...
