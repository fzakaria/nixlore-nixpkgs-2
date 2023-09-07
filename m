From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] emacs: allow using as shebang on darwin (`#!/... --script`)
Date: Thu, 07 Sep 2023 15:43:32 +0000
Message-ID: <253227.rc1318802039@nixpkgs.nixlore.dev>
In-Reply-To: <253227.patch.300fa2f8f260@nixpkgs.nixlore.dev>
References: <253227@nixpkgs.nixlore.dev> <253227.patch.300fa2f8f260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253227#discussion_r1318802039
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/emacs/wrapper.nix b/pkgs/build-support/emacs/wrapper.nix
> @@ -220,6 +225,7 @@ runCommand
>          --subst-var-by wrapperSiteLispNative "$deps/share/emacs/native-lisp" \
>          --subst-var-by prog "$emacs/Applications/Emacs.app/Contents/MacOS/Emacs"
>        chmod +x $out/Applications/Emacs.app/Contents/MacOS/Emacs
> +      wrapProgramBinary $out/Applications/Emacs.app/Contents/MacOS/Emacs

Is this thing also used as a shebang?  It looks like a GUI thing.  The command line `emacs` has already be wrapped in your above change.
