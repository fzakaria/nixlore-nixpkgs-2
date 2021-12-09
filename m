From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] treewide: remove unused bindings
Date: Thu, 09 Dec 2021 18:47:43 +0000
Message-ID: <149892.rc766063114@nixpkgs.nixlore.dev>
In-Reply-To: <149892.rc766050230@nixpkgs.nixlore.dev>
References: <149892@nixpkgs.nixlore.dev> <149892.rc766050230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/149892#discussion_r766063114
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/octave-packages.nix b/pkgs/top-level/octave-packages.nix
> @@ -33,11 +33,6 @@ makeScope newScope (self:
>        inherit computeRequiredOctavePackages;
>      };
>  
> -    wrapOctave = callPackage ../development/interpreters/octave/wrap-octave.nix {
> -      inherit octave;
> -      inherit (pkgs) makeSetupHook makeWrapper;
> -    };

This is not exported anywhere, either it is only used occasionally, or it should be inherited in the attrSet below, or it should be removed.
