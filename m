From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] plausible: init at 1.3.0
Date: Tue, 13 Jul 2021 12:44:27 +0000
Message-ID: <124055.c879055067@nixpkgs.nixlore.dev>
In-Reply-To: <124055@nixpkgs.nixlore.dev>
References: <124055@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124055#issuecomment-879055067
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@happysalada Another problem I have with `DynamicUser` is that I cannot figure out how to debug things well with it.

For me the `plausible` startup fails with

```
** (RuntimeError) Code: 81, e.displayText() = DB::Exception: Database `` doesn't exist (version 20.5.2.7)
```

because in some of its calls from `createdb.sh`, it seems to not pass the `CLICKHOUSE_DATABASE_URL=http://127.0.0.1:8123/default` setting all the way through, and make `?database=` requests (with empty string as the DB name), right after making two `?database=default` requests.

The usual approach is to `sudo -u plausible /path/to/createdb.sh`, running it directly, perhaps with `strace`.

This seems impossible with `DynamicUser`, because there is no user you could `sudo -u` as.

So while I like the concept of `DynamicUser`, it seems to currently block these more fundamental debugging / sysadmin facilities.
