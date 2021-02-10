From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [20.09] nextcloud does not start
Date: Wed, 10 Feb 2021 12:22:02 +0000
Message-ID: <112640.c776670475@nixpkgs.nixlore.dev>
In-Reply-To: <112640@nixpkgs.nixlore.dev>
References: <112640@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/112640#issuecomment-776670475
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay,
so the issue was that nextcloud was started as `bob`, because bob had user ID `1001`, which apparently was taken from nextcloud.
Because `bob` is first in `/etc/passwd`, nextcloud was started as `bob`, and auth to the DB failed.

I'll close this now because it was fixed (see below) and open an issue about UID hell in nixos.


---

The fix was:

* set `mutableUsers = false` in configuration
* give `bob` a new UID (1050 in my case)
* `systemctl stop phpfpm-nextcloud`
* deploy the system
* `systemctl stop phpfpm-nextcloud`
* `usermod -u 1050 bob` (which takes some time) on the running system
* `systemctl start phpfpm-nextcloud`

And hope it all works now.
