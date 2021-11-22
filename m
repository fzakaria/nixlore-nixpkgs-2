From: "pasqui23" <pasqui23@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Support XDG-conformant paths for internal Nix files
Date: Mon, 22 Nov 2021 22:21:01 +0000
Message-ID: <146515.rc754678047@nixpkgs.nixlore.dev>
In-Reply-To: <146515.patch.fb9ee158db8e@nixpkgs.nixlore.dev>
References: <146515@nixpkgs.nixlore.dev> <146515.patch.fb9ee158db8e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146515#discussion_r754678047
X-GitHub-Login: pasqui23
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/typesetting/tex/tetex/environment.patch b/pkgs/tools/typesetting/tex/tetex/environment.patch
> @@ -3,15 +3,17 @@ diff -rc --exclude=texmf.in tetex-src-3.0.orig/texk/kpathsea/texmf.in-teTeX tete
> [...]
>  + % TEXMFNIX is supposed to be unset. It's used by the Nix
>  + % system to add trees during the build of nix-expressions.
>  + 
>  + % TEXMFNIXHOME, for packages in the user environment.
> -+ TEXMFNIXHOME = $HOME/.nix-profile/share/texmf-nix
> ++ TEXMFNIXHOMELEGACY = $HOME/.nix-profile/share/texmf-nix
> ++ TEXMFNIXHOME = $XDG_DATA_HOME/nix/profile/share/texmf-nix
> ++ TEXMFNIXFALLBACK = ~/.local/share/nix/profile/share/texmf-nix

```suggestion
+ TEXMFNIXHOME = $XDG_STATE_HOME/nix/profile/share/texmf-nix
+ TEXMFNIXFALLBACK = ~/.local/state/nix/profile/share/texmf-nix
```
