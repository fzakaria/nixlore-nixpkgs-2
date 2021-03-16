From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kwin: Unwrap executable name for desktop file search
Date: Tue, 16 Mar 2021 20:52:33 +0000
Message-ID: <116549.rc595532009@nixpkgs.nixlore.dev>
In-Reply-To: <116549.rc595509493@nixpkgs.nixlore.dev>
References: <116549@nixpkgs.nixlore.dev> <116549.rc595509493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116549#discussion_r595532009
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/plasma-5/kwin/default.nix b/pkgs/desktops/plasma-5/kwin/default.nix
> @@ -37,6 +37,7 @@ mkDerivation {
>    patches = [
>      ./0001-follow-symlinks.patch
>      ./0002-xwayland.patch
> +    ./0001-NixOS-Unwrap-executable-name-for-.desktop-search.patch

I don't think this is needed. `git format-patch` handles naming the file from the commit message. The prefix is to order patches *in a group*, so that e.g. patch 0002 happens after 0001, because the reverse will not necessarily apply.

`0001` here is fine as it is not linked to the other two patches. It can be applied before or after the other two patches.

Or, let's say, let's see what the maintainer of the package thinks about that. But forcing arbitrary naming of the patch files compared to what the tooling gives is going to make it more awkward to work with.
