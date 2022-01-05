From: "D4ndellion" <D4ndellion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Update liquidsoap to 2.0.5
Date: Wed, 05 Jan 2022 03:51:46 +0000
Message-ID: <140777.rc778529904@nixpkgs.nixlore.dev>
In-Reply-To: <140777.rc767154253@nixpkgs.nixlore.dev>
References: <140777@nixpkgs.nixlore.dev> <140777.rc767154253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140777#discussion_r778529904
X-GitHub-Login: D4ndellion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/ocaml-packages.nix b/pkgs/top-level/ocaml-packages.nix
> @@ -383,6 +399,29 @@ let
>      ff-pbt = callPackage ../development/ocaml-modules/ff/pbt.nix { };
>      ff-sig = callPackage ../development/ocaml-modules/ff/sig.nix { };
>  
> +    ffmpeg = callPackage ../development/ocaml-modules/ffmpeg { };

I've now spent quite a few hours trying to accomplish this, but the end result seems extremely messy and overly complicated.

callPackages isn't really in the scope of the ocamlPackages set, so I'd have to access `pkgs.callPackages` which's scope probably doesn't include the required ocamlPackages. Accessing it with `pkgs.callPackagesWith ocamlPackages` probably wouldn't get me very far either as the question then becomes what do do with the other ocamlPackage sets...

In addition these ffmpeg packages are all really slightly different packages, which depend on each other. Most examples of callPackages seem to be building different versions of the package with basically the exact same build requirements.

My guess is that I'd need to do some magic with newScope here. But I think any such restructuring of the ocamlPackages subsystem is a little out of scope for this...

Maybe I'm missing something though, so if you have an obvious way of accomplishing this I'd be all ears. I don't think I fully understand callPackagesWith, newScope, and it's siblings.
