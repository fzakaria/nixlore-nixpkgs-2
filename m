From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] configure widevine for qutebrowser
Date: Wed, 05 Oct 2022 14:19:09 +0000
Message-ID: <194479.rc987979925@nixpkgs.nixlore.dev>
In-Reply-To: <194479.rc987421204@nixpkgs.nixlore.dev>
References: <194479@nixpkgs.nixlore.dev> <194479.rc987421204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194479#discussion_r987979925
X-GitHub-Login: rnhmjoj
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

> Users would have to opt-in and build qutebrowser in this configuration. That makes it the NixOS equivalent of users opting in to install qutebrowser and WideVine on some other distro.

Makes sense to me. So I'd say to keep the license meta as is.
