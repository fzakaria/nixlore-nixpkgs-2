From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pokemonsay: unstable-2021-10-05 -> 1.0.0
Date: Tue, 25 Oct 2022 14:29:05 +0000
Message-ID: <197605.c1290648540@nixpkgs.nixlore.dev>
In-Reply-To: <197605@nixpkgs.nixlore.dev>
References: <197605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197605#issuecomment-1290648540
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`pokemonsay -p relicanth "test"` hangs because `cowsay` is waiting for input on stdin. Ctrl+D prints the pokemon but without a message, writing a message on stdin followed by Ctrl+D displays just the message.

The call ends up looking like this:
```sh
/nix/store/00813c2da2ckn5dx9alkiaym5ah2fcd0-cowsay-3.04/bin/cowsay -f "/nix/store/l6dlhf7npj8cnqgqxmxihxwa9ccf8p6z-pokemonsay-1.0.0/share/pokemonsay/369_relicanth.cow" "" "test"
```

The empty `""` argument there seems to be what causes `cowsay` to wait for stdin input. (I don't know Perl so I'm guessing)
https://github.com/tnalpgge/rank-amateur-cowsay/blob/99058032db7cafbc507a3fbe8cae6be2d9f65ee3/cowsay#L93-L100
![Bildschirmfoto von 2022-10-25 16-02-56](https://user-images.githubusercontent.com/23431373/197795033-c3c512e8-a5c9-413e-b634-e2db94b5e21b.png)

It comes from the `word_wrap` variable being unset unless certain arguments are passed to `pokemonsay`.
https://github.com/HRKings/pokemonsay-newgenerations/blob/baccc6d2fe1897c48f60d82ff9c4d4c018f5b594/pokemonsay.sh#L152-L158

The `-n` option should disable wrapping, but just causes `cowsay` to bail when the used command line also specifies a message.
```
↪ /nix/store/00813c2da2ckn5dx9alkiaym5ah2fcd0-cowsay-3.04/bin/cowsay -n test
cow{say,think} version 3.03, (c) 1999 Tony Monroe
Usage: cowsay [-bdgpstwy] [-h] [-e eyes] [-f cowfile] 
          [-l] [-n] [-T tongue] [-W wrapcolumn] [message]
```

`-W 20` finally works.
![Bildschirmfoto von 2022-10-25 16-11-40](https://user-images.githubusercontent.com/23431373/197797006-a442d9e2-c917-42b8-82fe-a8659c012d66.png)
