From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/doc/rl-2211: document nsncd option
Date: Thu, 27 Oct 2022 15:43:34 +0000
Message-ID: <197986.rc1007071276@nixpkgs.nixlore.dev>
In-Reply-To: <197986.rc1006318518@nixpkgs.nixlore.dev>
References: <197986@nixpkgs.nixlore.dev> <197986.rc1006318518@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197986#discussion_r1007071276
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2211.section.md b/nixos/doc/manual/release-notes/rl-2211.section.md
> @@ -38,6 +38,17 @@ In addition to numerous new and upgraded packages, this release has the followin
>    for a transition period so that in time the ecosystem can switch without
>    breaking compatibility with any supported NixOS release.
>  
> +- `nscd` functionality, necessary to provide non-glibc-builtin NSS
> +  modules (such as `nss_systemd` or `nss_ldap`) can now be provided by
> +  `nsncd`, by setting `services.nscd.enableNsncd` to `true`.

That's a bit complicated. The upstream repo is `twosigma/nsncd`, but
it's missing host lookups. The code has been sent upstream, but it's not
yet clear in which form it'll get merged (see
https://github.com/twosigma/nsncd/discussions/44 for details).

There should be some more clarity on where this code lives until 23.05,
but I guess these details are a bit too much for the scope of these
release notes. The goal is to get people to test this out, see if this
improves things (which it should), and get some feedback in case there's
any issues.
