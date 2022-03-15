From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wrapGAppsHook: use makeBinaryWrapper
Date: Tue, 15 Mar 2022 18:49:44 +0000
Message-ID: <164163.rc827309810@nixpkgs.nixlore.dev>
In-Reply-To: <164163.rc826445052@nixpkgs.nixlore.dev>
References: <164163@nixpkgs.nixlore.dev> <164163.rc826445052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164163#discussion_r827309810
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/setup-hooks/make-binary-wrapper.sh b/pkgs/build-support/setup-hooks/make-binary-wrapper.sh
> @@ -33,6 +33,8 @@ assertExecutable() {
>  # To troubleshoot a binary wrapper after you compiled it,
>  # use the `strings` command or open the binary file in a text editor.
>  makeWrapper() {
> +    local NIX_CFLAGS_COMPILE NIX_CFLAGS_LINK
> +    unset NIX_CFLAGS_COMPILE NIX_CFLAGS_LINK

Sure, I'll make nice commit messages when this is a bit more figured out (I'm still waiting for feedback on whether this is the right way, and what other variables we should unset)
