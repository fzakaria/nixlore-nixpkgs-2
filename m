From: "leo60228" <leo60228@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] microsoft-edge-beta: init at 91.0.864.27
Date: Thu, 20 May 2021 19:06:24 +0000
Message-ID: <123805.c845401819@nixpkgs.nixlore.dev>
In-Reply-To: <123805@nixpkgs.nixlore.dev>
References: <123805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123805#issuecomment-845401819
X-GitHub-Login: leo60228
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I based this heavily on the Google Chrome package. They're unsurprisingly
very similar, I'd be surprised if anything was necessary on one but not the
other.

On Thu, May 20, 2021, 3:05 PM Jonathan Ringer ***@***.***>
wrote:

> ***@***.**** commented on this pull request.
> ------------------------------
>
> In pkgs/applications/networking/browsers/microsoft-edge/default.nix
> <https://github.com/NixOS/nixpkgs/pull/123805#discussion_r636393581>:
>
> > +    test -e $out/share/microsoft/$appname/libEGL.so
> +    ln -s libEGL.so $out/share/microsoft/$appname/libEGL.so.1
> +    test -e $out/share/microsoft/$appname/libGLESv2.so
> +    ln -s libGLESv2.so $out/share/microsoft/$appname/libGLESv2.so.2
>
> are the test commands necessary anymore?
> ------------------------------
>
> In pkgs/top-level/all-packages.nix
> <https://github.com/NixOS/nixpkgs/pull/123805#discussion_r636394059>:
>
> > @@ -16846,6 +16846,8 @@ in
>
>    microsoft_gsl = callPackage ../development/libraries/microsoft_gsl { };
>
> +  microsoft-edge-beta = callPackage ../applications/networking/browsers/microsoft-edge { gconf = gnome2.GConf; };
>
> cc @NixOS/gnome <https://github.com/orgs/NixOS/teams/gnome> is there a
> better alternative to using something from gnome2?
>
> —
> You are receiving this because you authored the thread.
> Reply to this email directly, view it on GitHub
> <https://github.com/NixOS/nixpkgs/pull/123805#pullrequestreview-664793148>,
> or unsubscribe
> <https://github.com/notifications/unsubscribe-auth/AB7X32P663HRG4HXLESQAD3TOVMOLANCNFSM45HBTZQQ>
> .
>
