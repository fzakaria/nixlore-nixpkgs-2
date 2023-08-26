From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Emacs creates native-lisp directories unconditionally
Date: Sat, 26 Aug 2023 04:49:52 +0000
Message-ID: <247804.c1694160263@nixpkgs.nixlore.dev>
In-Reply-To: <247804@nixpkgs.nixlore.dev>
References: <247804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/247804#issuecomment-1694160263
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I cannot reproduce it.

Steps:
```
> echo $NIX_PROFILES
/run/current-system/sw /nix/var/nix/profiles/default /etc/profiles/per-user/me /home/me/.nix-profile

> rm -f ~/.nix-profile

> nix run github:NixOS/nixpkgs/ce5e4a6ef2e59d89a971bc434ca8ca222b9c7f5e#emacs29 -- -q --init-directory=/tmp/init-dir

> # exit Emacs

> file ~/.nix-profile
/home/me/.nix-profile: cannot open `/home/me/.nix-profile' (No such file or directory)
```

BTW, the value of `native-comp-eln-load-path` is `("/tmp/init-dir/eln-cache/" "/nix/store/hash-emacs-29.1-rc1/lib/emacs/29.1/native-lisp/")`, which indicates another bug: adding NIX_PROFILES to `native-comp-eln-load-path` in [site-start.el](https://github.com/NixOS/nixpkgs/blob/8a390e0210770ca386ed49a251a13b9e52776b79/pkgs/applications/editors/emacs/site-start.el#L39-L46) does not take effect.
