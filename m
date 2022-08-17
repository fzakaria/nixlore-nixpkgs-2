From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacs: enable native-comp
Date: Wed, 17 Aug 2022 13:42:59 +0000
Message-ID: <176780.rc947951614@nixpkgs.nixlore.dev>
In-Reply-To: <176780.rc947914416@nixpkgs.nixlore.dev>
References: <176780@nixpkgs.nixlore.dev> <176780.rc947914416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176780#discussion_r947951614
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/site-start.el b/pkgs/applications/editors/emacs/site-start.el
> @@ -53,6 +53,9 @@ least specific (the system profile)"
>                          (nix--profile-paths))
>                  native-comp-eln-load-path)))
>  
> +;;; Disable asynchronously deferred native-comp by default
> +(setq native-comp-deferred-compilation nil)

Deleting this line `(setq native-comp-deferred-compilation nil)` does have performance benifits but users will need some compilation if they install packages not from nixpkgs. (You can see the release notes for more information about this).

Some users don't want that compilation:

@wahjava wrote in https://github.com/NixOS/nixpkgs/pull/168076#issuecomment-1094511748
> it uses 100% CPU (in its default configuration) when you install any new packages for native compilation

I set `native-comp-deferred-compilation` to `nil` in this pr to have less impact on users. However, I would love to remove this line `(setq native-comp-deferred-compilation nil)` and instead add instructions that users don't want this can set `(setq native-comp-deferred-compilation nil)` in their init file, like what @axelf4 said and @adisbladis agreed in #168076:

> Would not those users be better off disabling just-in-time native compilation in their init files, while still benefiting from the packaged Emacs distribution being ahead-of-time compiled?

What do you think?
