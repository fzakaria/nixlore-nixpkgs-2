From: "KoviRobi" <KoviRobi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_nixos/users-groups:_Use_user_name_not_attribute?= =?utf-8?q?_name_for_/etc/profiles/=E2=80=A6?=
Date: Tue, 07 Jul 2020 13:37:51 +0000
Message-ID: <89951.c654866290@nixpkgs.nixlore.dev>
In-Reply-To: <89951@nixpkgs.nixlore.dev>
References: <89951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89951#issuecomment-654866290
X-GitHub-Login: KoviRobi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, fixed that problem, turns out it was my `/etc/passwd` containing
```
\0\0...\0::::::
```
that is, a lot of null characters, followed by an empty entry. Must have been some corruption at some point, that I caused, which would explain why I didn't see it on any other machine.
