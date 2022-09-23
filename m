From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lapce: 0.1.2 -> unstable-2022-09-21
Date: Fri, 23 Sep 2022 16:34:38 +0000
Message-ID: <192163.rc978861433@nixpkgs.nixlore.dev>
In-Reply-To: <192163.rc977792552@nixpkgs.nixlore.dev>
References: <192163@nixpkgs.nixlore.dev> <192163.rc977792552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192163#discussion_r978861433
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/lapce/default.nix b/pkgs/applications/editors/lapce/default.nix
> @@ -17,28 +17,33 @@
> [...]
>      pkg-config
>      perl
>      copyDesktopItems
> +    wrapGAppsHook # FIX: No GSettings schemas are installed on the system
> +    gobject-introspection
>    ];
>  
> +  cargoPatches = [ ./treesitterfix.patch ];

> Just checked, this patch is already in [lapce/lapce@c5a924e](https://github.com/lapce/lapce/commit/c5a924ef34250e9117e2b57c19c1f29f6b9b3ea7).

Then we should use that straight away which makes it way more clearer than downloading a big patch.

> But what about the `version` attribute? Right now it's `v0.2.0`, but what happened if I just use the currently latest master commit (at least that's what I got from your explanation).

It is going to contain the date which is ``unstable-2022-09-21`` for the linked commit.

> @SuperSandro2000 So it's preferred to use fetchpatch to get the patch from the magic github link to keep repo size smaller?

Yes, especially if the patch is 7k lines or so. Also the link is not magic.



> url = "https://github.com/lapce/lapce/compare/v0.2.0...MinusGix:36c0eb5.diff[](https://github.com/lapce/lapce/compare/v0.2.0...MinusGix:36c0eb5.diff)";

Using short shas is forbidden because they can become invalid over time. Also using links from forks is not that nice because they could be deleted in the future and then the link is no longer working.

----

We should switch to downloading an unstable version from the commit because we are essentially doing that already, only more complicated. If there is a new release with the fixes we need we can switch to that.
