From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/dendrite: signing key can only be accessed by root
Date: Sun, 12 Jun 2022 17:14:57 +0000
Message-ID: <173509.c1153237540@nixpkgs.nixlore.dev>
In-Reply-To: <173509@nixpkgs.nixlore.dev>
References: <173509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/173509#issuecomment-1153237540
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The /var/lib/private thing is explained in `systemd.exec(5)`:
> If DynamicUser= is used, the logic for CacheDirectory=, LogsDirectory= and StateDirectory= is slightly altered: the directories are created below /var/cache/private, /var/log/private and /var/lib/private, respectively, which are host directories made inaccessible to unprivileged users, which ensures that access to these directories cannot be gained through dynamic user ID recycling. Symbolic links are created to hide this difference in behaviour. Both from perspective of the host and from inside the unit, the relevant directories hence always appear directly below /var/cache, /var/log and /var/lib.

Basically Dendrite is running with a dynamically allocated user that exists as long as the service is running. Since, file systems only store users IDs in the file ownership, if another user gets assigned (in a very rare case) the ID previously used by Dendrite (recycled) it could peek at its files, that's why systemd moves the service directories under one no one can traverse except root.

It seems you created the `/var/lib/dendrite` directory before systemd set up the directory: I'm a bit baffled at this because the `dendrite` user is not supposed to exists at this point. I'm not sure how/what ownership you gave the key.

What happens if you create the key *after* starting the service? (Is this even possible?)

Anyway, I'd suggest you use `systemd.tmpfiles.rules` to make sure the permissions/ownership are more persistent.
