From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/users-groups: createHome: Ensure HOME permissions, fix description
Date: Wed, 16 Dec 2020 14:57:15 +0000
Message-ID: <106995.c746424244@nixpkgs.nixlore.dev>
In-Reply-To: <106995@nixpkgs.nixlore.dev>
References: <106995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106995#issuecomment-746424244
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On Wed, Dec 16, 2020 at 03:05:26PM +0100, andi@srht.l.notmuch.email wrote:
> There was a comment on the PR (https://github.com/NixOS/nixpkgs/pull/106995#pullrequestreview-553511183):
> 
> @aanderse commented on this pull request.
> Thanks for the contribution klemens. How do you intend that I have users directories remain `0750` after this
> is merged? It is important that I retain the ability to effectively set the mode of home directories.
The last paragraph how such scenarios are best dealt with manually, i.e. by
not using `createHome':

    Avoid yet another configuration option to have administrators make a
    clear and simple choice between securely managing home directories
    and optionally defering management to own code (taking care of custom
    location, ownership, mode, extended attributes, etc.).

One might also add an option for the mode, but I'd argue against it for the
sake of avoiding feature creap;  with mode, there's perhaps a custom group
option around the corner as well, others might even want to fiddle timestamps
on the home directory or what not.

Enforcing `0750` is a deliberate choice to ensure a *secure* default.
