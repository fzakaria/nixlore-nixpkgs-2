From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add roswell.
Date: Tue, 27 Apr 2021 09:50:24 +0000
Message-ID: <120763.rc621051932@nixpkgs.nixlore.dev>
In-Reply-To: <120763@nixpkgs.nixlore.dev>
References: <120763@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120763#discussion_r621051932
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/roswell/default.nix b/pkgs/development/roswell/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +
> +  configurePhase = ''
> +    runHook preConfigure
> +    sh bootstrap && ./configure --prefix $out
> +    runHook postConfigure
> +  '';
> +
> +  postFixup = "wrapProgram $out/bin/ros --add-flags 'lisp=sbcl-bin/system sbcl-bin.version=system' --prefix PATH : ${sbcl}/bin --argv0 ros";

```suggestion
  postInstall = ''
    wrapProgram $out/bin/ros \
      --add-flags 'lisp=sbcl-bin/system sbcl-bin.version=system' \
      --prefix PATH : ${lib.makeBinPath [ sbcl ]} --argv0 ros
  '';
```
