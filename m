From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS: can't get machine FQDN when resolved is enabled
Date: Wed, 04 Aug 2021 13:31:16 +0000
Message-ID: <132646.c892661064@nixpkgs.nixlore.dev>
In-Reply-To: <132646@nixpkgs.nixlore.dev>
References: <132646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/132646#issuecomment-892661064
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This suggests something inside the resolve module resolves things differently.

Yes, `systemd` doesn't know about the domain name, only the hostname. IIRC it should work with this:
```
hosts:     mymachines files resolve [!UNAVAIL=return] myhostname dns
```

**Edit:** Not so sure anymore, I might have forgotten some details. IIRC `resolve` should also look at `/etc/hosts`.
From `man systemd-resolved`:
> - The mappings defined in /etc/hosts are resolved to their configured addresses and back, but they will not affect lookups for non-address types (like MX). Support for /etc/hosts may be disabled with ReadEtcHosts=no, see resolved.conf(5).
> - This resolver reads and caches /etc/hosts internally. (In other words, nss-resolve replaces nss-files in addition to nss-dns). Entries in /etc/hosts have highest priority.
> - Some names are always resolved internally (see Synthetic Records above). Traditionally they would be resolved by nss-files, and only if provided in /etc/hosts.

Not sure what's the best solution here and if we should maybe just do what `systemd` does and drop the FQDN again from `/etc/hosts` if that causes more problems than it's worth (I lost track of all the advantages and drawbacks).

The `Synthetic Records` likely cause this problem:
> - The local, configured hostname is resolved to all locally configured IP addresses ordered by their scope, or — if none are configured — the IPv4 address 127.0.0.2 (which is on the local loopback interface) and the IPv6 address ::1 (which is the local host).


> What does hostname --fqdn do under the hood?

It was implemented like this when I last looked at it: https://gist.github.com/primeos/8f7f8e1e95518076ef38924125a2f921
