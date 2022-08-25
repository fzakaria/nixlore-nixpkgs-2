From: "ryantm" <ryantm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pulseaudio: add darwin support
Date: Thu, 25 Aug 2022 04:48:12 +0000
Message-ID: <184329.c1226771205@nixpkgs.nixlore.dev>
In-Reply-To: <184329@nixpkgs.nixlore.dev>
References: <184329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184329#issuecomment-1226771205
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@wegank I think this is using features that are past Nix 2.3 which is the [current min ver](https://github.com/NixOS/nixpkgs/blob/master/lib/minver.nix)

Strange that our eval CI does not catch this.

```ShellSession
# /nix/store/6fr58pqy02hmgw1h7b9nqmv7vlp3v346-nix-2.3.15/bin/nix repl
warning: unknown setting 'experimental-features'
Welcome to Nix version 2.3.15. Type :? for help.

nix-repl> (./${"hi"})
error: syntax error, unexpected '.', at (string):1:2
```

```ShellSession
# nix repl
Welcome to Nix 2.10.3. Type :? for help.

nix-repl> (./${"hi"})
/hi
```
