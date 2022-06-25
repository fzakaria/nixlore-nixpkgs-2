From: "shikanime" <shikanime@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] crc: init at 2.4.1 with aarch64-darwin support
Date: Sat, 25 Jun 2022 19:40:33 +0000
Message-ID: <179048.c1166350269@nixpkgs.nixlore.dev>
In-Reply-To: <179048@nixpkgs.nixlore.dev>
References: <179048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179048#issuecomment-1166350269
X-GitHub-Login: shikanime
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's true that I forgot to run the pre/post hooks in the build phase 👀

I also discovered that the crc build phase uses a `SHELL` variable which is assumed by default to be `/bin/bash` but as this assumption is not true in NixOS, the build failed on my side without passing explicitly the nix store shell :

```shell
make SHELL=$SHELL
```

But works on your side because you are using macOS which kinda uses FHS.

Thanks for continuing the work I left ✿◕‿◕) It is true that I still have some thingies to on my master branch but the [crc branch](https://github.com/shikanime/nixpkgs/tree/crc) is alright, you can also mp on Twitter [@shikalegend](https://twitter.com/Shikalegend) 👀
