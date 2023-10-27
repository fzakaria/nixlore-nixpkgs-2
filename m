From: "999eagle" <999eagle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS: can't get machine FQDN when resolved is enabled
Date: Fri, 27 Oct 2023 10:33:41 +0000
Message-ID: <132646.c1782684381@nixpkgs.nixlore.dev>
In-Reply-To: <132646@nixpkgs.nixlore.dev>
References: <132646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/132646#issuecomment-1782684381
X-GitHub-Login: 999eagle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've tried again with `nscd` instead of `nsncd` now and it shows the exact same issue with the same logs in `systemd-resolved`. The "default" `nscd` apparently also tries to resolve the FQDN using IPv6 first. `systemd-resolved` still resolves the short hostname to `::1` with the name `localhost` as that's the first name matching `::1` in `/etc/hosts`.
Manually changing `/etc/hosts` to contain the line `::1 $fqdn $hostname localhost` makes `systemd-resolved` correctly return the FQDN. The discussion in #119236 which was already linked here before seems to be very relevant to this.

Edit: My workaround for this has been `system.nssDatabases.hosts = lib.mkOrder 500 ["files"];` which still works now. If this is set, no DNS requests for my hostname hit `systemd-resolved` and `getent hosts` has some interesting differences.
```
# with the workaround applied
$ getent hosts ::1
::1             localhost
$ getent hosts $hostname
::1             $fqdn $hostname

# without the workaround
$ getent hosts ::1
::1             localhost $hostname $fqdn
$ getent hosts $hostname
::1             localhost
```
