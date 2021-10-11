From: "dschrempf" <dschrempf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: localtime: Failed to start GeoClue2 Client
Date: Mon, 11 Oct 2021 16:44:58 +0000
Message-ID: <130555.c940188425@nixpkgs.nixlore.dev>
In-Reply-To: <130555@nixpkgs.nixlore.dev>
References: <130555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/130555#issuecomment-940188425
X-GitHub-Login: dschrempf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I get the very same error messages. I dug around a bit and it seems that the configuration file of `geoclue` is missing the user `localtimed`. (Or maybe it should have a `localtimed` section?

```
+ cat /etc/geoclue.conf
...
[localtime]
allowed=true
system=true
users=
...
```
(The main process of the `localtime` deamon is run by `localtimed`). However, this is all a little guess work...
