From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nextcloud-client segfaults at startup
Date: Sun, 30 Oct 2022 05:41:15 +0000
Message-ID: <198535.c1296120399@nixpkgs.nixlore.dev>
In-Reply-To: <198535@nixpkgs.nixlore.dev>
References: <198535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/198535#issuecomment-1296120399
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @bjornfor Did you change anything about your setup since you got these errors?

No. That's the weird part. This is how I remember the sequence of events:

* On nixos 22.05 I see nextcloud segfault / fail to start.
* I checkout an old nixpkgs and see nextcloud working fine. (I'm not rebuilding my whole system, just building nextcloud-client and launching it.)
* I'm confident enough in the behaviour (tried multiple good/bad revisions) that I set off an automated bisect. (Still no reboots in between.)
* Bisect completes.
* I run `nextcloud` from `nixpkgs-unstable` to see if it's affected too, but it works there.
* I re-check `nextcloud` on nixos-22.05 and now it works there too!

I actually didn't reboot until *after* everything started working again -- and it continues to work now after rebooting. (Did running `nextcloud` from `nixpkgs-unstable` fix it?!)
