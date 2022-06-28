From: "2gn" <2gn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pngloss: init at unstable-2020-11-25
Date: Tue, 28 Jun 2022 08:31:54 +0000
Message-ID: <179345.rc908196101@nixpkgs.nixlore.dev>
In-Reply-To: <179345.rc907513972@nixpkgs.nixlore.dev>
References: <179345@nixpkgs.nixlore.dev> <179345.rc907513972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179345#discussion_r908196101
X-GitHub-Login: 2gn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/graphics/pngloss/default.nix b/pkgs/tools/graphics/pngloss/default.nix
> @@ -0,0 +1,22 @@
> [...]
> +  
> +  meta = with lib;{
> +    description = "Lossy compression of PNG images";
> +    homepage = "https://github.com/foobaz/pngloss";
> +    license = licenses.mit;
> +    platforms = platforms.all;
> +  };
> +}

Thank you for your review. To make this PR, I referred to some unofficial manuals that explains how to *build a project with Makefile using nix, so I didn't understand much of the philosophy.
> When you are fetching code from github, it is preferred to use fetchFromGitHub instead of fetchzip. It has an easier and more native interface.

I see. It looks far neater than the way I did. 

> The programs/tools go into nativeBuildInputs, because when you cross compile they still have to be native to your own architecture, not the one you're compiling to.

pkg-config was not installed on my darwin environment, and I didn't know where to put that in. Now I understand it...

>Then a bigger mistake, instead of supplying your own build script mkDerivation can do all of it for you already.
In your build script you still seem to copy the binary over manually, so I included that in the idiomatic way by using the installPhase.

I also didn't know that mkDerivation does all the stuff automagically...

I've learned a lot of things from this review. Again, thank you so much.
