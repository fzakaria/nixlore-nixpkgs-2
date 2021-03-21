From: "fogti" <fogti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] digitemp: init at 3.7.2
Date: Sun, 21 Mar 2021 23:26:30 +0000
Message-ID: <117151.rc598355685@nixpkgs.nixlore.dev>
In-Reply-To: <117151.rc598354915@nixpkgs.nixlore.dev>
References: <117151@nixpkgs.nixlore.dev> <117151.rc598354915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117151#discussion_r598355685
X-GitHub-Login: fogti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/digitemp/default.nix b/pkgs/tools/misc/digitemp/default.nix
> @@ -0,0 +1,68 @@
> [...]
> +
> +  installPhase = ''
> +    runHook preInstall
> +    install -D -t $out/bin digitemp_*
> +  '' + (lib.optionalString (defaultAdapter != "") ''
> +    pushd $out/bin
> +    ln -s "digitemp_${defaultAdapter}" digitemp
> +    popd

I got rid of it. I probably won't add it back, as it is almost trivial to create a symlink derivation.
