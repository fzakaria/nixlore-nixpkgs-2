From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixosTests.signal-desktop is failing on master
Date: Fri, 22 Jul 2022 21:42:11 +0000
Message-ID: <181463.c1192953677@nixpkgs.nixlore.dev>
In-Reply-To: <181463@nixpkgs.nixlore.dev>
References: <181463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/181463#issuecomment-1192953677
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just had a brief look (sorry for the delay, I don't have as much time anymore).
Luckily the encryption still seems to work.
`/home/alice/.config/Signal/sql/db.sqlite: data` is fine and I also dumped the content to the log with `hexdump` and it looks like random data / garbage (-> encrypted).

However, the behaviour of `sqlite` seems to have indeed changed... :o
The command succeeds now and outputs just this:
```
(finished: must succeed: su - alice -c 'sqlite3 ~/.config/Signal/sql/db.sqlite .databases', in 0.11 seconds)
main: /home/alice/.config/Signal/sql/db.sqlite r/w
```

Theoretically we could just remove that command but for extra security I'd find it best to replace it with something that still works. However, it seems best to simply replace `.databases` with `.tables` (or (full)schema):
```
machine: must fail: su - alice -c 'sqlite3 ~/.config/Signal/sql/db.sqlite .tables'
machine # [   47.036720] su[1178]: Successful su for alice by root
machine # [   47.041049] su[1178]: pam_unix(su:session): session opened for user alice(uid=1000) by (uid=0)
machine # Error: file is not a database
machine # [   47.116070] su[1178]: pam_unix(su:session): session closed for user alice
(finished: must fail: su - alice -c 'sqlite3 ~/.config/Signal/sql/db.sqlite .tables', in 0.12 seconds)
```

I'll send in a quick PR.
Thanks for the report and pinging me! :)
