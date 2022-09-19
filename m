From: "osama-re" <osama-re@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] emacs: fix emacs packages with new fetchers
Date: Mon, 19 Sep 2022 11:01:05 +0000
Message-ID: <191769.rc974118594@nixpkgs.nixlore.dev>
In-Reply-To: <191769.rc974105578@nixpkgs.nixlore.dev>
References: <191769@nixpkgs.nixlore.dev> <191769.rc974105578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191769#discussion_r974118594
X-GitHub-Login: osama-re
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/emacs/melpa.nix b/pkgs/build-support/emacs/melpa.nix
> @@ -35,11 +35,24 @@ import ./generic.nix { inherit lib stdenv emacs texinfo writeText gcc; } ({
> [...]
> +      rev = "c3c535e93d9dc92acd21ebc4b15016b5c3b90e7d";
> +      sha256 = "17z0wbqdd6fspbj43yq8biff6wfggk74xgnaf1xx6ynsp1i74is5";
> +    };
> +
> +    patches = [ ./package-build-dont-use-mtime.patch ];
> +
> +    dontConfigure = true;
> +    dontBuild = true;

No, it doesn't succeed. it needs emacs as a build input, and i don't know if that's okay.
The previous approach was to just copy the repo and load it to emacs, so i didn't want to change that.
