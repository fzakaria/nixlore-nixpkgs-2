From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: failing upgrade from 22.0.0.11 to 22.1.0.1: Updates between multiple major versions and downgrades are unsupported
Date: Wed, 25 Aug 2021 15:46:53 +0000
Message-ID: <135544.c905634678@nixpkgs.nixlore.dev>
In-Reply-To: <135544@nixpkgs.nixlore.dev>
References: <135544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/135544#issuecomment-905634678
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Please is there a bug report opened so I can follow it?

I think I explained this somewhere in https://github.com/NixOS/nixpkgs/issues/69414. tl;dr to make sure that host-side network is correctly set up *while* the nspawn instance starts, you'll need systemd-networkd. I'm working on this, but it may take a little bit until we're done there.

> Please is there any workaround?

It's incredibly dirty, but I used to work around this with the following code in the past:

``` nix
{  systemd.services.nextcloud-setup = {
    serviceConfig.Type = lib.mkForce "simple";

    path = [ pkgs.netcat ];
    script = lib.mkBefore ''
      until nc -z ${dbHost} 5432; do
        echo Waiting for DB...
        sleep 2
      done
    '';
  }; 
}
```

> Well, actually the config is in /var/lib/nextcloud/xtcloud.softwareworkers.it/config/config.php:

OK yeah, this seems correct, I actually realized that according to the stack trace you initially posted, the version numbers are also correct.

There are now two things we can do (unless there's a response from the nextcloud issue you've opened in the meantime):

* try to reproduce this with a fresh instance (i.e. setup a Nextcloud 22.0, try to upgrade it to 22.1) and if that triggered the bug as well, please share the config, the nixpkgs revisions you've used and the steps you made to reproduce.
* optionally, we can do some `var_dump`-debugging on your instance like this:
  * clone github.com/nextcloud/server, check out `22.1.0`
  * add `var_dump($currentVendor); var_dump($oldVersion); var_dump($newVersion); var_dump($allowedPreviousVersions);` to line 197 (method `isUpgradePossible` in `lib/private/Updater.php`).
  * create a diff-file via `git diff > debug.patch`
  * deploy this to your nextcloud by replacing `pkgs.nextcloud22` with `pkgs.nextcloud22.overrideAttrs (old: { patches = (old.patches or []) ++ [ ./debug.patch ]; }`
  * paste the output of `nextcloud-setup.service`

Sorry for this "martial" approach, but I don't really know what's going on there considering that the upgrade check should actually pass according to my current understanding.
