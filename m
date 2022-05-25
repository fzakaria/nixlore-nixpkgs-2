From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: can't launch pgadmin4 on master
Date: Wed, 25 May 2022 09:05:25 +0000
Message-ID: <169322.c1136988794@nixpkgs.nixlore.dev>
In-Reply-To: <169322@nixpkgs.nixlore.dev>
References: <169322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/169322#issuecomment-1136988794
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

NOTE: mainProgram set in https://github.com/NixOS/nixpkgs/pull/174010

Sorry to bump the thread for an unrelated issue but I am a bit puzzled by pgadmin4 on nixos and thought you might know since it's a silly question. 

First of all it's weird that `-h` or `--help` is useless:
```
$ pgadmin4 --help
ERROR  : Failed to create the directory /var/lib/pgadmin:
           [Errno 13] Permission denied: '/var/lib/pgadmin'
HINT :   Create the directory /var/lib/pgadmin, ensure it is writeable by
         'teto', and try again, or, create a config_local.py file
         and override the SQLITE_PATH setting per
         https://www.pgadmin.org/docs/pgadmin4/6.8/config_py.html
```
Seems like the path on unstable is rather `/var/lib/postgresql/13` so I followed the hint, added the config_local.py with `SQLITE_PATH="/var/lib/postgresql/13"` to no avail. How do you use pgadmin @gador ? do you use it on non-nixos then ?
