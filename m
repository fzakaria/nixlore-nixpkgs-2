From: "hraban" <hraban@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] sbcl: cleanup old versions
Date: Tue, 11 Apr 2023 05:27:06 +0000
Message-ID: <209024.rc1162316159@nixpkgs.nixlore.dev>
In-Reply-To: <209024.rc1162065123@nixpkgs.nixlore.dev>
References: <209024@nixpkgs.nixlore.dev> <209024.rc1162065123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209024#discussion_r1162316159
X-GitHub-Login: hraban
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/clpm/default.nix b/pkgs/development/tools/clpm/default.nix
> @@ -4,7 +4,9 @@
>  , wrapLisp
>  # Broken on newer versions:
>  # https://gitlab.common-lisp.net/clpm/clpm/-/issues/51
> -, sbcl_2_0_8
> +# Once that bug is fixed, replace this with regular ‘sbcl’ and remove all
> +# references to sbcl 2.1.9 from nixpkgs, including from sbcl/2.x.nix.
> +, _sbcl_2_1_9

I like the idea but it would need to somehow reuse the sbcl/2.x.nix builder probably. This solution just replaces the source, but doesn't override the `version` which is used to determine special flags to build SBCL 2.1.9: an envvar and compresion flag. We're lucky because 2.1.9 didn't need any patches, so maybe we can hard-code those flags, but it does get quite hairy. If there is a way of reusing the builder function directly it'd be a lot nicer, though when all is said and done, I feel like this might be more work and spaghetti than just including _2_1_9 this way for a while.

I checked it to be sure and it doesn't work this way (the lack of those custom flags breaks it).

Any further ideas welcome.
