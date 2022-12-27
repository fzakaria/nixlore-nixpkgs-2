From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/fail2ban: RFC42-ize
Date: Tue, 27 Dec 2022 14:15:37 +0000
Message-ID: <201907.c1365934325@nixpkgs.nixlore.dev>
In-Reply-To: <201907@nixpkgs.nixlore.dev>
References: <201907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201907#issuecomment-1365934325
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Now the configuration is generated in this format:
```
[Definition]
dbfile=/var/lib/fail2ban/fail2ban.sqlite3
logtarget=SYSLOG
pidfile=/run/fail2ban/fail2ban.pid
socket=/run/fail2ban/fail2ban.sock
```
Can it be generated like this?
```
[Definition]
dbfile = /var/lib/fail2ban/fail2ban.sqlite3
logtarget = SYSLOG
pidfile = /run/fail2ban/fail2ban.pid
socket = /run/fail2ban/fail2ban.sock
```
Add space between parameter and value. As in the default configuration `/etc/fail2ban/jail.conf`.
