From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add roswell.
Date: Wed, 28 Apr 2021 11:55:26 +0000
Message-ID: <120763.rc622102804@nixpkgs.nixlore.dev>
In-Reply-To: <120763.r646964941@nixpkgs.nixlore.dev>
References: <120763@nixpkgs.nixlore.dev> <120763.r646964941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120763#discussion_r622102804
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/roswell/default.nix b/pkgs/development/roswell/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +
> +  postInstall = ''
> +    wrapProgram $out/bin/ros \
> +      --add-flags 'lisp=sbcl-bin/system sbcl-bin.version=system' \
> +      --prefix PATH : ${lib.makeBinPath [ sbcl ]} --argv0 ros
> +  '';
> +
> +  nativeBuildInputs = [ autoreconfHook makeWrapper ];

```suggestion
  nativeBuildInputs = [ autoconf automake makeWrapper ];
  
```
