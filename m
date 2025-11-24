From: "suominen" <suominen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Requiring `hostname` to be a single domain label is fairly heavy handed for some networks
Date: Mon, 24 Nov 2025 06:11:58 +0000
Message-ID: <94011.c3569063357@nixpkgs.nixlore.dev>
In-Reply-To: <94011@nixpkgs.nixlore.dev>
References: <94011@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/94011#issuecomment-3569063357
X-GitHub-Login: suominen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've been happy since picking up the following from this PR:

```
boot.kernel.sysctl."kernel.hostname" = config.networking.fqdn;
```

With that, `hostname` returns the value I prefer, and I have not noticed any ill effects.

```
: wolfburn:~; hostname
wolfburn.x.gw.fi
: wolfburn:~; hostname -f
wolfburn.x.gw.fi
```

```
: wolfburn:~; cat /etc/hosts
127.0.0.1 localhost

127.0.0.2 wolfburn.x.gw.fi wolfburn
```

```
: wolfburn:~; grep hosts /etc/nsswitch.conf
hosts:     mymachines files myhostname dns
```
