From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/49] Generate tiny compiled binary for wrapping executables
Date: Thu, 09 Dec 2021 13:55:14 +0000
Message-ID: <124556.rc765810378@nixpkgs.nixlore.dev>
In-Reply-To: <124556.patch.39b0aa415c67@nixpkgs.nixlore.dev>
References: <124556@nixpkgs.nixlore.dev> <124556.patch.39b0aa415c67@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124556#discussion_r765810378
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -608,7 +608,9 @@ in
>  
>    makeBinaryWrapper = makeSetupHook {
>      deps = [ dieHook ];
> -  } ../build-support/setup-hooks/make-binary-wrapper.sh;
> +  } (runCommand "make-binary-wrapper.sh" {} ''
> +      substitute ${../build-support/setup-hooks/make-binary-wrapper.sh} $out --replace " cc " " ${gcc}/bin/cc "

I think it'd be safer to use `@cc@` instead of this substitution.
