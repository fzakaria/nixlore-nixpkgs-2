From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] release: Slightly adjust release-critical packages
Date: Thu, 26 May 2022 13:58:36 +0000
Message-ID: <174734.rc882700422@nixpkgs.nixlore.dev>
In-Reply-To: <174734.patch.24bd72fd836b@nixpkgs.nixlore.dev>
References: <174734@nixpkgs.nixlore.dev> <174734.patch.24bd72fd836b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174734#discussion_r882700422
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/release.nix b/pkgs/top-level/release.nix
> @@ -102,15 +101,14 @@ let
> [...]
>                # Needed by contributors to test PRs (by inclusion of the PR template)
>                jobs.nixpkgs-review.x86_64-linux
>                # Needed for support
>                jobs.nix-info.x86_64-linux
>                jobs.nix-info-tested.x86_64-linux
>                # Ensure that X11/GTK are in order.
> -              jobs.thunderbird-unwrapped.x86_64-linux
> +              jobs.firefox-unwrapped.x86_64-linux

I think both are fine in this list, but thank you for considering firefox.

> Also replace thunderbird with firefox because more people use it and it
feels better maintained in general

Realistically, `buildMozillaMach` is the shared build process for both packages, so it receives roughly the same amount of maintenance.
