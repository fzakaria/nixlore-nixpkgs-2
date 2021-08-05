From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dnschef: init at 0.4
Date: Thu, 05 Aug 2021 10:39:05 +0000
Message-ID: <131092.rc683337229@nixpkgs.nixlore.dev>
In-Reply-To: <131092.rc676055233@nixpkgs.nixlore.dev>
References: <131092@nixpkgs.nixlore.dev> <131092.rc676055233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131092#discussion_r683337229
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -2541,6 +2541,10 @@ in
>  
>    dgen-sdl = callPackage ../misc/emulators/dgen-sdl { };
>  
> +  dnschef = callPackage ../tools/networking/dnschef {
> +    inherit (python3Packages) buildPythonApplication dnslib;

I don't think we should add `dnslib` to Nixpkgs top level, because it is only usable as a python library. If we forgot to package a bundled command, that's a topic for another PR.

Most python applications are packaged either as part of pythonPackages sets with an alias at top level, which I don't think is applicable here, or they are packaged here in `all-packages.nix` using `python3Packages.callPackage`. That function will also remove the need for this `inherit` and you can then remove `python3Packages` from your parameter list.
