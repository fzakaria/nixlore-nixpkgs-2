From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] discord: add text-to-speech
Date: Sun, 09 Apr 2023 19:48:18 +0000
Message-ID: <224565.c1501200468@nixpkgs.nixlore.dev>
In-Reply-To: <224565@nixpkgs.nixlore.dev>
References: <224565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224565#issuecomment-1501200468
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This ~doubles the closure size of discord

```sh
$ nix path-info ./result --closure-size | cut -f2 | numfmt --to=iec-i --suffix=B
     693MiB
$ nix path-info ./result1 --closure-size | cut -f2 | numfmt --to=iec-i --suffix=B
     1.5GiB
```


```sh
$ nix path-info -rsSh ./result1 | LC_ALL=C sort -hk3
...
/nix/store/bh3ci5pnxsjh94mfa5p464r3znfjkqvz-mbrola-3.3                                   	644.7M	675.6M
/nix/store/4bhz852k964bxksph00wcmkrhfndla6n-espeak-ng-1.51.1                             	 11.9M	798.3M
/nix/store/da4r62mwm7cim2h4vcam0vnrs00l7h1h-speech-dispatcher-0.11.2                     	 26.7M	  1.1G
/nix/store/sjzhzdxm07c75i0azcn3d8znwpzsmncn-discord-canary-0.0.150                       	222.4M	  1.4G
```

please put it behind a `withTTS` arg that's false by default
