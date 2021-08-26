From: "gbiscuolo" <gbiscuolo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: failing upgrade from 22.0.0.11 to 22.1.0.1: Updates between multiple major versions and downgrades are unsupported
Date: Thu, 26 Aug 2021 09:11:31 +0000
Message-ID: <135544.c906233666@nixpkgs.nixlore.dev>
In-Reply-To: <135544@nixpkgs.nixlore.dev>
References: <135544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/135544#issuecomment-906233666
X-GitHub-Login: gbiscuolo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello,

> > Please is there a bug report opened so I can follow it?
> 
> I think I explained this somewhere in #69414. tl;dr to make sure that host-side network is correctly set up _while_ the nspawn instance starts, you'll need systemd-networkd. I'm working on this, but it may take a little bit until we're done there.

Thank you for the info!

> > Please is there any workaround?
> 
> It's incredibly dirty, but I used to work around this with the following code in the past:

Interesting workaround, I'll try that later thanks!

[...]

> There are now two things we can do (unless there's a response from the nextcloud issue you've opened in the meantime):

No response from upstream for now, so I'm going to try both things you are suggesting (see below).

Meanwhile, I'd like to try to install the ``22.0.0`` version I was using in the container before the upgrade of the nextcloud22 nixpkg in NixOS 21.05; I guess this *should* work since the database has not been upgraded and the service should start as before the package upgrade from 22.0.0 to 22.1.0 AFAIU.

Is it possible to do this using a ``pkgs.nextcloud22.overrideAttrs`` variable in my container config?

I guess I should use a `pkgs.nextcloud22.overrideAttrs` like this:

```
pkgs.nextcloud22.overrideAttrs (oldAttrs: rec {
  version = "22.0.0";
  sha256 = "FIXME";
});
```
but I'm not sure: please any suggestion?

Also, how can I get the right value for `sha256` given I get a different value if I use `curl 'https://download.nextcloud.com/server/releases/nextcloud-${version}.tar.bz2.sha256'` as suggested in the nextcloud package source (
https://github.com/NixOS/nixpkgs/blob/bc1a0f56812a26018d19aa6501a8eb1aa3edb6ed/pkgs/servers/nextcloud/default.nix#L71) ?

For example, the nixos22 now have a `sha256 = "sha256-SCCAj3mRRoU2BOH6J9fykkSQGKRNxzv5KKl7AgKDGLo=";` value but the result of the above curl command is `4820808f799146853604e1fa27d7f292449018a44dc73bf928a97b02028318ba`.

> * try to reproduce this with a fresh instance (i.e. setup a Nextcloud 22.0, try to upgrade it to 22.1) and if that triggered the bug as well, please share the config, the nixpkgs revisions you've used and the steps you made to reproduce.

This is the second thing I'm going to try because I really hope to have a working service ASAP.

Anyway, now we have nextcloud22 package at `Version: 22.1.0` (in NixOS 21-05), how can I install the `22.0` version please? I think I should apply the overrides drafted above right?

> * optionally, we can do some `var_dump`-debugging on your instance like this:
>   
>   * clone github.com/nextcloud/server, check out `22.1.0`
>   * add `var_dump($currentVendor); var_dump($oldVersion); var_dump($newVersion); var_dump($allowedPreviousVersions);` to line 197 (method `isUpgradePossible` in `lib/private/Updater.php`).
>   * create a diff-file via `git diff > debug.patch`
>   * deploy this to your nextcloud by replacing `pkgs.nextcloud22` with `pkgs.nextcloud22.overrideAttrs (old: { patches = (old.patches or []) ++ [ ./debug.patch ]; }`
>   * paste the output of `nextcloud-setup.service`

This is the third thing I'm going to do since I'd really like to understand what went wrong here.  The steps are clear thanks!

> Sorry for this "martial" approach, but I don't really know what's going on there considering that the upgrade check should actually pass according to my current understanding.

Given the situation, I like you "martial" approach, after all debugging is a mission sometimes ;-)

Please give me the suggestion I need to apply the overrideAttrs I need (see above) and I'll be able to go on with this debugging session.

Thank you for your support! Giovanni.
