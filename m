From: "hmenke" <hmenke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacs: enable native-comp
Date: Wed, 17 Aug 2022 13:41:12 +0000
Message-ID: <176780.rc947949484@nixpkgs.nixlore.dev>
In-Reply-To: <176780.rc947914416@nixpkgs.nixlore.dev>
References: <176780@nixpkgs.nixlore.dev> <176780.rc947914416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176780#discussion_r947949484
X-GitHub-Login: hmenke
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

When someone has lots of packages from ELPA, then after launching Emacs it will try to compile all of these packages which is quite heavy on CPU. I agree with the author of the PR that it is better to make the native compilation for user packages opt-in.
