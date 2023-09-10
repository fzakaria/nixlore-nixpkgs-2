From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] emacs: allow using as shebang on darwin (`#!/... --script`)
Date: Sun, 10 Sep 2023 12:24:22 +0000
Message-ID: <253227.rc1320760492@nixpkgs.nixlore.dev>
In-Reply-To: <253227.rc1318802039@nixpkgs.nixlore.dev>
References: <253227@nixpkgs.nixlore.dev> <253227.rc1318802039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253227#discussion_r1320760492
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/emacs/wrapper.nix b/pkgs/build-support/emacs/wrapper.nix
> @@ -220,6 +225,7 @@ runCommand
>          --subst-var-by wrapperSiteLispNative "$deps/share/emacs/native-lisp" \
>          --subst-var-by prog "$emacs/Applications/Emacs.app/Contents/MacOS/Emacs"
>        chmod +x $out/Applications/Emacs.app/Contents/MacOS/Emacs
> +      wrapProgramBinary $out/Applications/Emacs.app/Contents/MacOS/Emacs

My opinion is that an end user of a software should be able to use it in Nixpkgs the same way she would use it in Ubuntu or Arch - at least ideally, and obviously changing some bits like `apt install -> nix build`.

We can't even suppose Emacs ∩ Nixpkgs is composed of programmers only,  because [SnowflakeOS](https://snowflakeos.org/).

So, I  am not against this here.
