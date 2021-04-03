From: "gebner" <gebner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [20.09] gogs: 0.11.91 -> 0.12.3
Date: Sat, 03 Apr 2021 11:19:18 +0000
Message-ID: <118390.c812851397@nixpkgs.nixlore.dev>
In-Reply-To: <118390@nixpkgs.nixlore.dev>
References: <118390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118390#issuecomment-812851397
X-GitHub-Login: gebner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oops.

I was just testing this upgrade.  Gogs starts up fine, so I thought everything is fine.  But apparently the database scheme is different now. :-/
```
2021/04/03 12:56:57 [xorm] [warn]  2021/04/03 12:56:57.214686 Table user has column login_type but struct has not related field
2021/04/03 12:56:57 [xorm] [warn]  2021/04/03 12:56:57.214782 Table user has column created but struct has not related field
2021/04/03 12:56:57 [xorm] [warn]  2021/04/03 12:56:57.214792 Table user has column updated but struct has not related field
2021/04/03 12:56:57 [xorm] [warn]  2021/04/03 12:56:57.214809 Table user has column num_followings but struct has not related field
2021/04/03 12:56:57 [xorm] [warn]  2021/04/03 12:56:57.215248 Table public_key has column created but struct has not related field
...
```
As a result, when you try to log in, you get a 500 error...
