From: "zookatron" <zookatron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sublime-merge: askpass bug fix
Date: Wed, 24 Jun 2020 22:49:57 +0000
Message-ID: <90685.rc445213750@nixpkgs.nixlore.dev>
In-Reply-To: <90685.rc443127401@nixpkgs.nixlore.dev>
References: <90685@nixpkgs.nixlore.dev> <90685.rc443127401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90685#discussion_r445213750
X-GitHub-Login: zookatron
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

Huh, good catch, looks like this was introduced in the last version bump to the package, I don't usually use the dev version so I didn't notice. Just pushed up another commit to this branch that fixes this.
