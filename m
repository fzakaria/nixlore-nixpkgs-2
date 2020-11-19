From: "zakame" <zakame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] perlPackages.WWWTwilioAPI: init at 0.21
Date: Thu, 19 Nov 2020 05:34:13 +0000
Message-ID: <104240.c730140711@nixpkgs.nixlore.dev>
In-Reply-To: <104240@nixpkgs.nixlore.dev>
References: <104240@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104240#issuecomment-730140711
X-GitHub-Login: zakame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `examples.pl` got installed in the lib (alongside the module,) probably needs removing (or moving it elsewhere prior to the `perl Makefile.PL` call so it doesn't get picked up:)

```shell
θ60° [zakame:~/.cache … -review/pr-104240] % tree results/perl530Packages.WWWTwilioAPI/
results/perl530Packages.WWWTwilioAPI/
├── lib
│   └── perl5
│       ├── 5.30.3
│       │   └── x86_64-linux-thread-multi
│       │       └── perllocal.pod
│       └── site_perl
│           └── 5.30.3
│               ├── WWW
│               │   └── Twilio
│               │       ├── API.pm
│               │       └── examples.pl
│               └── x86_64-linux-thread-multi
│                   └── auto
│                       └── WWW
│                           └── Twilio
│                               └── API
└── nix-support
    └── propagated-build-inputs

14 directories, 4 files
```

(I think this is also an upstream issue, we could probably report it too...)
