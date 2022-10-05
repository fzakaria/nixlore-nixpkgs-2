From: "emmanuelrosa" <emmanuelrosa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] configure widevine for qutebrowser
Date: Wed, 05 Oct 2022 00:36:47 +0000
Message-ID: <194479.rc987435083@nixpkgs.nixlore.dev>
In-Reply-To: <194479.rc987421204@nixpkgs.nixlore.dev>
References: <194479@nixpkgs.nixlore.dev> <194479.rc987421204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194479#discussion_r987435083
X-GitHub-Login: emmanuelrosa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/qutebrowser/default.nix b/pkgs/applications/networking/browsers/qutebrowser/default.nix
> @@ -123,14 +125,15 @@ in mkDerivationWith python3Packages.buildPythonApplication rec {
> [...]
>      )
>    '';
>  
>    meta = with lib; {
>      homepage    = "https://github.com/The-Compiler/qutebrowser";
>      description = "Keyboard-focused browser with a minimal GUI";
> -    license     = licenses.gpl3Plus;
> +    license     = if enableWideVine then licenses.unfree else licenses.gpl3Plus;

It's also possible to argue that the package hasn't changed (and the license should be left as GPL3+) because there's no top-level attribute which provides qutebrowser with the `enableWideVine` flag enabled. Users would have to opt-in and build qutebrowser in this configuration. That makes it the NixOS equivalent of users opting in to install qutebrowser and WideVine on some other distro. 

It also means that the ofborg build probably didn't build the intended package configuration.
