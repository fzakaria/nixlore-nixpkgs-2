From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] darkman: init at 1.3.1
Date: Fri, 15 Jul 2022 00:27:42 +0000
Message-ID: <181164.rc921711228@nixpkgs.nixlore.dev>
In-Reply-To: <181164.patch.f8f58a16dbfe@nixpkgs.nixlore.dev>
References: <181164@nixpkgs.nixlore.dev> <181164.patch.f8f58a16dbfe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181164#discussion_r921711228
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/darkman/default.nix b/pkgs/applications/misc/darkman/default.nix
> @@ -0,0 +1,49 @@
> [...]
> +    runHook preBuild
> +    make build
> +    runHook postBuild
> +  '';
> +
> +  installPhase = ''
> +    runHook preInstall
> +    make DESTDIR=$out PREFIX=/ install

We do not use DESTDIR often, indeed it is bad practice in Nixpkgs.

Usually `DESTDIR` is used as a "before targz-ing the package" in other distros. However, Nixpkgs installs things directly on Nix Store.

You should therefore do something like 

```suggestion
    make PREFIX=$out install
```

Or even better, set `makeFlags = [ "PREFIX=$(out)"  ];`
