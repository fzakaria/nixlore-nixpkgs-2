From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] qtwebengine: use pure sandbox lib
Date: Fri, 19 Mar 2021 17:27:16 +0000
Message-ID: <116528.rc597856055@nixpkgs.nixlore.dev>
In-Reply-To: <116528.patch.7efa98178f13@nixpkgs.nixlore.dev>
References: <116528@nixpkgs.nixlore.dev> <116528.patch.7efa98178f13@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116528#discussion_r597856055
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/darwin/apple-sdk/default.nix b/pkgs/os-specific/darwin/apple-sdk/default.nix
> @@ -241,6 +241,18 @@ in rec {
> [...]
> +
> +      installPhase = ''
> +        mkdir -p $out/include $out/lib
> +        ln -s "${lib.getDev sdk}/include/sandbox.h" $out/include/sandbox.h
> +        cp "${darwin-stubs}/usr/lib/libsandbox.1.tbd" $out/lib
> +        ln -s libsandbox.1.tbd $out/lib/libsandbox.tbd
> +      '';
> +    };

Just a note:
cc #67166
This may could use (currently unimplemented) `__propagatedImpureHostDeps = [ "/usr/bin/libsandbox.1.dylib" ]`
