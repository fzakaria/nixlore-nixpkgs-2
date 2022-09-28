From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] treewide: clean up
Date: Wed, 28 Sep 2022 20:34:31 +0000
Message-ID: <193132.rc982837439@nixpkgs.nixlore.dev>
In-Reply-To: <193132.rc982829596@nixpkgs.nixlore.dev>
References: <193132@nixpkgs.nixlore.dev> <193132.rc982829596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193132#discussion_r982837439
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/octave-packages.nix b/pkgs/top-level/octave-packages.nix
> @@ -33,11 +31,6 @@ makeScope newScope (self:
>        inherit computeRequiredOctavePackages;
>      };
>  
> -    wrapOctave = callPackage ../development/interpreters/octave/wrap-octave.nix {

the file is still used in `pkgs/development/interpreters/octave/default.nix`

this is removed because it is in a `let in` that is not used in the rest of the file
