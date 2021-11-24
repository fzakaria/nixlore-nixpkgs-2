From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] translate-shell: added missing (runtime) dependency on hexdump
Date: Wed, 24 Nov 2021 13:44:03 +0000
Message-ID: <146322.c977891952@nixpkgs.nixlore.dev>
In-Reply-To: <146322@nixpkgs.nixlore.dev>
References: <146322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146322#issuecomment-977891952
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ahh right, yeah I can reproduce with just
```
❯ PATH="" result/bin/trans -s en -t pl "hello world"
sh: line 1: hexdump: command not found
```

After this PR it works
```
❯ PATH="" result/bin/trans -s en -t pl "hello world"
hello world

Witaj świecie

Translations of hello world
[ English -> Polski ]

hello world
    Witaj świecie, czeŚć Świecie, cześć świecie!
```

Sorry for being a bit annoying, I just wanted to make sure we have an actual matching problem/solution pair :)
