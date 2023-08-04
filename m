From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib: add lib.getExe' function
Date: Fri, 04 Aug 2023 13:59:21 +0000
Message-ID: <247115.c1665656085@nixpkgs.nixlore.dev>
In-Reply-To: <247115@nixpkgs.nixlore.dev>
References: <247115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247115#issuecomment-1665656085
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Whenever stringifying derivation it results in bin output if it is available.

I believe this is because `bin` is the first entry in `outputs`:
https://github.com/NixOS/nixpkgs/blob/66aedfd010204949cb225cf749be08cb13ce1813/pkgs/desktops/plasma-5/oxygen.nix#L38

```nix
nix-repl> toString tzdata
"/nix/store/hwdckdgh3y73qravhmx7dmkv825zbipi-tzdata-2023c"

nix-repl> tzdata ? bin
true
```
