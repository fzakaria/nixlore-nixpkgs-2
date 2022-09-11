From: "viraptor" <viraptor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] metasploit: 6.2.16 -> 6.2.22
Date: Sun, 11 Sep 2022 02:24:04 +0000
Message-ID: <190704.c1242851106@nixpkgs.nixlore.dev>
In-Reply-To: <190704@nixpkgs.nixlore.dev>
References: <190704@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190704#issuecomment-1242851106
X-GitHub-Login: viraptor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So the new gemset is not correct. sqlite3 depends on mini_portile2 now. With the dependency added, we get:
```
Building sqlite3-ruby using packaged sqlite3.
2 retrie(s) left for sqlite-autoconf-3390300.tar.gz (Failed to open TCP connection to www.sqlite.org:443 (getaddrinfo: nodename nor servname provided, or not known))
1 retrie(s) left for sqlite-autoconf-3390300.tar.gz (Failed to open TCP connection to www.sqlite.org:443 (getaddrinfo: nodename nor servname provided, or not known))
0 retrie(s) left for sqlite-autoconf-3390300.tar.gz (Failed to open TCP connection to www.sqlite.org:443 (getaddrinfo: nodename nor servname provided, or not known))
Failed to open TCP connection to www.sqlite.org:443 (getaddrinfo: nodename nor servname provided, or not known)
*** extconf.rb failed ***
```
🤦
Sqlite3 gem will need some fixing up. (starting with ver 1.5.0)

https://github.com/sparklemotion/sqlite3-ruby/blob/4bf6f66222696bf2037da1e667c8f385b9322205/ext/sqlite3/extconf.rb#L144-L148
