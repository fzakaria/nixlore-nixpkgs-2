From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stargate-libcds: init at 1.0.0
Date: Tue, 09 Nov 2021 15:48:57 +0000
Message-ID: <145157.rc745750453@nixpkgs.nixlore.dev>
In-Reply-To: <145157.patch.37e6fd602685@nixpkgs.nixlore.dev>
References: <145157@nixpkgs.nixlore.dev> <145157.patch.37e6fd602685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145157#discussion_r745750453
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/stargate-libcds/default.nix b/pkgs/development/libraries/stargate-libcds/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +  # Remove unecessary tests (valgrind, coverage)
> +  patches = [ ./Makefile.patch ];
> +
> +  doCheck = true;
> +
> +  installPhase = ''
> +    install -D libcds.so -t $out/usr/lib/
> +  '';

maybe this should be installed to `$out/lib` instead?
```suggestion
  installPhase = ''
    runHook preInstall
    install -D libcds.so -t $out/usr/lib/
    runHook postInstall
  '';
```
