From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/mysql: module cleanup
Date: Mon, 20 Dec 2021 20:21:39 +0000
Message-ID: <151255.c998242698@nixpkgs.nixlore.dev>
In-Reply-To: <151255@nixpkgs.nixlore.dev>
References: <151255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151255#issuecomment-998242698
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Izorkin yes - the `description` now states:
```
<note><para>
          If left as the default value of <literal>/var/lib/mysql</literal> this directory will automatically be created before the MySQL
          server starts, otherwise you are responsible for ensuring the directory exists with appropriate ownership and permissions.
          </para></note>
```
You can either create this directory imperatively or add your own `systemd.tmpfiles.rules` entry.

I have found many times that we make too many assumptions when creating directories that cause many bugs for users.
