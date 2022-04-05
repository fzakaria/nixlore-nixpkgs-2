From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wolfram-engine: init at 13.0.1
Date: Tue, 05 Apr 2022 13:07:05 +0000
Message-ID: <166909.rc842763260@nixpkgs.nixlore.dev>
In-Reply-To: <166909.patch.2055f8530493@nixpkgs.nixlore.dev>
References: <166909@nixpkgs.nixlore.dev> <166909.patch.2055f8530493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166909#discussion_r842763260
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/math/wolfram-engine/default.nix b/pkgs/applications/science/math/wolfram-engine/default.nix
> @@ -0,0 +1,160 @@
> [...]
> +      ln -s $out/libexec/${dirName}/Executables/$path $out/bin/$path
> +    done
> +
> +    # Install man pages
> +    mkdir -p $out/share/man/man1/
> +    for mp in math.1 mcc.1 wolframscript.1; do
> +      ln -s $out/libexec/${dirName}/SystemFiles/SystemDocumentation/Unix/$mp $out/share/man/man1/$mp
> +    done

Please use installManPage with a wildcard.
