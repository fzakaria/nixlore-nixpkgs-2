From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Introduce Arcan
Date: Sun, 30 May 2021 17:21:53 +0000
Message-ID: <123287.rc642104881@nixpkgs.nixlore.dev>
In-Reply-To: <123287.patch.090000c06422@nixpkgs.nixlore.dev>
References: <123287@nixpkgs.nixlore.dev> <123287.patch.090000c06422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123287#discussion_r642104881
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/durden/default.nix b/pkgs/desktops/durden/default.nix
> @@ -0,0 +1,60 @@
> [...]
> +  applRoot = pname;
> +
> +  buildInputs = [
> +    arcan
> +    xarcan
> +  ];
> +
> +  installPhase = ''

When using `installPhase` this way, always prepend `runHook preInstall` and append `runHook postInstall`.

This is useful for maintainers of package overlays - they can modify the behaviour of a code without hard-changing the code.

```suggestion
  installPhase = ''
    runHook preInstall
    
```
