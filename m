From: "michaelCTS" <michaelCTS@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Init: chromium darwin
Date: Wed, 19 Jul 2023 07:23:03 +0000
Message-ID: <244152.rc1267651432@nixpkgs.nixlore.dev>
In-Reply-To: <244152.rc1267084049@nixpkgs.nixlore.dev>
References: <244152@nixpkgs.nixlore.dev> <244152.rc1267084049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244152#discussion_r1267651432
X-GitHub-Login: michaelCTS
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/make-darwin-app/default.nix b/pkgs/build-support/make-darwin-app/default.nix
> @@ -0,0 +1,74 @@
> [...]
> +      # expects a .app folder in the source folder
> +      mkdir $out/Applications
> +      cp -r ${appName}.app/ $appDir
> +    fi
> +
> +    # Make application available in bin/
> +    if [[ "${toString wrapBinary}" = "1" ]] ; then
> +      makeWrapper $binDir/${binaryName} $out/bin/${pname}

It seems to have something to do with the location of the binary. It can't find the framework and libs otherwise. The same goes for firefox, which comes from a `.dmg`. Executing the wrapped binary from any CWD works, but if the binary is moved or linked to (`ln`), it doesn't work.

If someone else wants to invest the time to patch the binary, they can be my guest.
