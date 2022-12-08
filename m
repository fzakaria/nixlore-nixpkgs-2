From: "adam-gaia" <adam-gaia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Syncthing: device ID has trailing '\n' when read with builtins.readFile
Date: Thu, 08 Dec 2022 16:10:44 +0000
Message-ID: <204891.c1342959741@nixpkgs.nixlore.dev>
In-Reply-To: <204891@nixpkgs.nixlore.dev>
References: <204891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/204891#issuecomment-1342959741
X-GitHub-Login: adam-gaia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@bjornfor
```
$ hexdump -C ./id
00000000  52 50 51 57 46 49 54 2d  46 4f 33 59 34 5a 54 2d  |RPQWFIT-FO3Y4ZT-|
00000010  48 4d 56 35 48 56 49 2d  43 5a 32 32 33 50 46 2d  |HMV5HVI-CZ223PF-|
00000020  32 34 4b 4f 4e 4f 4d 2d  46 35 41 33 4e 58 37 2d  |24KONOM-F5A3NX7-|
00000030  37 41 4c 33 4c 5a 36 2d  4e 42 49 32 36 51 52 0a  |7AL3LZ6-NBI26QR.|
00000040
```

I think that means there isn't a newline, right? I think I'd expect a final line with `0a` indicating a newline.
