From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacs: append /run/wrappers/bin to tramp-remote-path
Date: Thu, 07 Sep 2023 03:43:43 +0000
Message-ID: <252610.rc1318050015@nixpkgs.nixlore.dev>
In-Reply-To: <252610.patch.f67dadfe64cc@nixpkgs.nixlore.dev>
References: <252610@nixpkgs.nixlore.dev> <252610.patch.f67dadfe64cc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252610#discussion_r1318050015
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/site-start.el b/pkgs/applications/editors/emacs/site-start.el
> @@ -68,7 +68,10 @@ least specific (the system profile)"
>    ;; TODO: We should also add the other `NIX_PROFILES' to this path.
>    ;; However, these are user-specific, so we would need to discover
>    ;; them dynamically after connecting via `tramp'
> -  '(add-to-list 'tramp-remote-path "/run/current-system/sw/bin"))
> +  '(progn
> +     (add-to-list 'tramp-remote-path "/run/current-system/sw/bin")
> +     (add-to-list 'tramp-remote-path "/run/wrappers/bin"))
> +  )

In lisp, `)` is almost never put in a new line.
```suggestion
     (add-to-list 'tramp-remote-path "/run/wrappers/bin")))
```
