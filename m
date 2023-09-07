From: "hraban" <hraban@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] emacs: allow using as shebang on darwin (`#!/... --script`)
Date: Thu, 07 Sep 2023 15:47:54 +0000
Message-ID: <253227.rc1318807273@nixpkgs.nixlore.dev>
In-Reply-To: <253227.rc1318802039@nixpkgs.nixlore.dev>
References: <253227@nixpkgs.nixlore.dev> <253227.rc1318802039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253227#discussion_r1318807273
X-GitHub-Login: hraban
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/emacs/wrapper.nix b/pkgs/build-support/emacs/wrapper.nix
> @@ -220,6 +225,7 @@ runCommand
>          --subst-var-by wrapperSiteLispNative "$deps/share/emacs/native-lisp" \
>          --subst-var-by prog "$emacs/Applications/Emacs.app/Contents/MacOS/Emacs"
>        chmod +x $out/Applications/Emacs.app/Contents/MacOS/Emacs
> +      wrapProgramBinary $out/Applications/Emacs.app/Contents/MacOS/Emacs

I did it for completeness and consistency, not sure what people actually do with their scripts.

Honestly, making things user friendly for Emacs users is always a total shot in the dark because they are so varied, and many of them are not programmers at all. Although I have a vague suspicion that share will be far lower in the Nix Users ∩ Emacs Users community 😂

All in all I just thought it'd be nice to be consistent, and I don't really see a big cost to it here, but this isn't exactly a precious PR to me so if you disagree I can be swayed about as easily as a blade of grass.
