From: "MatthewCroughan" <MatthewCroughan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: update-users-groups.pl malformed JSON string, neither array, object, number, string or atom, at character offset 0
Date: Sat, 14 Aug 2021 20:50:04 +0000
Message-ID: <126971.c898957331@nixpkgs.nixlore.dev>
In-Reply-To: <126971@nixpkgs.nixlore.dev>
References: <126971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/126971#issuecomment-898957331
X-GitHub-Login: MatthewCroughan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In private chat, we discovered that the `auto-subuid-map` file had been corrupted somehow:

```
[matthew@nasa:~]$ cat /var/lib/nixos/auto-subuid-map.bak 

[matthew@nasa:~]$ cat /var/lib/nixos/auto-subuid-map
{"l33":165536,"matthew":100000,"astral0":165536}

[matthew@nasa:~]$ xxd /var/lib/nixos/auto-subuid-map.bak 
00000000: 0000 0000 0000 0000 0000 0000 0000 0000  ................
00000010: 0000 0000 0000 0000 0000 0000 0000 0000  ................

[matthew@nasa:~]$ xxd /var/lib/nixos/auto-subuid-map
00000000: 7b22 6c33 3322 3a31 3635 3533 362c 226d  {"l33":165536,"m
00000010: 6174 7468 6577 223a 3130 3030 3030 2c22  atthew":100000,"
00000020: 6173 7472 616c 3022 3a31 3635 3533 367d  astral0":165536}
00000030: 0a                                       .
````

The issue has been fixed by removing the file with `rm /var/lib/nixos/auto-subuid-map`.
