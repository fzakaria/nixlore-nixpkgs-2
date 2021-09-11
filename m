From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] souffle: 2.0.2 -> 2.1
Date: Sat, 11 Sep 2021 14:04:18 +0000
Message-ID: <135688.rc706617127@nixpkgs.nixlore.dev>
In-Reply-To: <135688.patch.b128655c6285@nixpkgs.nixlore.dev>
References: <135688@nixpkgs.nixlore.dev> <135688.patch.b128655c6285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135688#discussion_r706617127
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/souffle/default.nix b/pkgs/development/compilers/souffle/default.nix
> @@ -1,40 +1,43 @@
> [...]
>    propagatedBuildInputs = [ ncurses zlib sqlite libffi ];
>  
> -  # see 565a8e73e80a1bedbb6cc037209c39d631fc393f and parent commits upstream for
> -  # Wno-error fixes
> -  patchPhase = ''
> -    substituteInPlace ./src/Makefile.am \
> -      --replace '-Werror' '-Werror -Wno-error=deprecated -Wno-error=other'
> +  patches = [ ./bash-completion-dir.patch ./lsb-release.patch ];

```suggestion
  patches = [
    ./bash-completion-dir.patch
    ./lsb-release.patch
  ];
```
