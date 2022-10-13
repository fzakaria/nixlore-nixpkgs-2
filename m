From: "jlamur" <jlamur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] configure widevine for qutebrowser
Date: Thu, 13 Oct 2022 18:14:40 +0000
Message-ID: <194479.rc994974792@nixpkgs.nixlore.dev>
In-Reply-To: <194479.rc987421204@nixpkgs.nixlore.dev>
References: <194479@nixpkgs.nixlore.dev> <194479.rc987421204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194479#discussion_r994974792
X-GitHub-Login: jlamur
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

I left the GPL3+ license, as proposed.
