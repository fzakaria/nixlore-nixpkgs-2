From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacs: enable native-comp
Date: Thu, 18 Aug 2022 08:30:37 +0000
Message-ID: <176780.rc948809441@nixpkgs.nixlore.dev>
In-Reply-To: <176780.rc947914416@nixpkgs.nixlore.dev>
References: <176780@nixpkgs.nixlore.dev> <176780.rc947914416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176780#discussion_r948809441
X-GitHub-Login: lheckemann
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

I think I prefer not setting this. Everything else in this file looks like me to distro-compatibility code, which I think is a lot more appropriate for us to decide on, as opposed to user preferences, which I think should be left to upstream (for defaults) and, well, the users :)

I think removing it but suggesting it to users in the release notes would be good.
