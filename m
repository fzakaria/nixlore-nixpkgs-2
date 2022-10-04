From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] configure widevine for qutebrowser
Date: Tue, 04 Oct 2022 23:58:03 +0000
Message-ID: <194479.rc987421204@nixpkgs.nixlore.dev>
In-Reply-To: <194479.patch.ae83ba7b41af@nixpkgs.nixlore.dev>
References: <194479@nixpkgs.nixlore.dev> <194479.patch.ae83ba7b41af@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194479#discussion_r987421204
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

I'm not sure if this is right: qutebrowser is GPL3+ and the fact that you can dynamically load some proprietary object at runtime shouldn't change that.

However you could say that this package would be distributing a proprietary library along with qutebrowser: this is not allowed by the GPL unless either it has an exception clause specifically for this library or the library is a "System Library", which is probably not this case.

This sort of mess is why I generally don't want anything to do with proprietary software.
