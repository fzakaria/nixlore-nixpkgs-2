From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd: make services with DynamicUser depend on nscd
Date: Sun, 29 Nov 2020 20:48:31 +0000
Message-ID: <105354.c735451687@nixpkgs.nixlore.dev>
In-Reply-To: <105354@nixpkgs.nixlore.dev>
References: <105354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105354#issuecomment-735451687
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `sslh` is a special beast here - we have some iptables commands that run as a `ExecStartPre` script, so we require name lookups immediately at startup.
> 
> I think this qualifies it for adding a `After=nss-user-lookup.target` as per [freedesktop.org/software/systemd/man/systemd.special.html#nss-user-lookup.target](https://www.freedesktop.org/software/systemd/man/systemd.special.html#nss-user-lookup.target):
> 
> > All services for which the availability of the full user/group database is essential should be ordered after this target, but not pull it in.
> 
> `systemd.services.nscd.wantedBy` contains a `nss-user-lookup.target`, so this should be sufficient.
> 
> I don't think adding a dependency to nscd for all services started with `DynamicUser=true` is correct - while it's true `nss_systemd` is a non-glibc nss module, and we provide non-glibc nss modules via nscd, there's nothing saying a service started will try to lookup its username at startup time.
> 
> On the other hand, services not making use of `DynamicUser=yes` can still depend on a fully functional user/group database at startup - imagine configuring nginx.conf to run as a uid which is provided via LDAP.
> 
> Let's add `After=nss-user-lookup.target` to `sslh.service`.

This might be true but it is also a bit of a foot gun. This is not what you would expect looking at the code.
