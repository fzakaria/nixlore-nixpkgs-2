From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sublime-merge: askpass bug fix
Date: Tue, 23 Jun 2020 16:04:53 +0000
Message-ID: <90685.rc444338440@nixpkgs.nixlore.dev>
In-Reply-To: <90685.rc443127401@nixpkgs.nixlore.dev>
References: <90685@nixpkgs.nixlore.dev> <90685.rc443127401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90685#discussion_r444338440
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/sublime-merge/common.nix b/pkgs/applications/version-management/sublime-merge/common.nix
> @@ -53,6 +53,16 @@ in let
> [...]
> +      # We need to replace the ssh-askpass-sublime executable because the default one
> +      # will not function properly, in order to work it needs to pass an argv[0] to
> +      # the sublime_merge binary, and the built-in version will will try to call the
> +      # sublime_merge wrapper script which cannot pass through the original argv[0] to
> +      # the sublime_merge binary. Thankfully the ssh-askpass-sublime functionality is
> +      # very simple and can be replaced with a simple bash script.
> +      rm ssh-askpass-sublime
> +      echo -e "#!${stdenv.shell}\nexec -a /ssh-askpass-sublime $out/.sublime_merge-wrapped" > ssh-askpass-sublime

Awesome, thanks a lot! I was trying to nix-review this PR, but it seems that the hashes incorrect?

```
hash mismatch in fixed-output derivation '/nix/store/w9n393mak5rgsqzm85j46r0c7rwrcpgy-sublime_merge_build_2011_x64.tar.xz':
  wanted: sha256:0r5qqappaiicc4srk08az2vx42m7b6a75yn2ji5pv4w4085hlrzp
  got:    sha256:0hi9glnvkv46hdzp70dglrc3pj9zlrmcfn4bm6r86hiiragibm89
```

It seems that the same hash is used for the dev and non-dev version?
