From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] staging-next 2022-07-21
Date: Mon, 25 Jul 2022 17:03:38 +0000
Message-ID: <182386.c1194359242@nixpkgs.nixlore.dev>
In-Reply-To: <182386@nixpkgs.nixlore.dev>
References: <182386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182386#issuecomment-1194359242
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> * [ ]  `evolution-data-server`; maintainers: @NixOS/gnome (hmm, seems not synced with our `lib.teams.gnome`, but perhaps Jan will be OK anyway)
>       [hydra.nixos.org/build/185044078](https://hydra.nixos.org/build/185044078)  (later build hasn't finished yet on Hydra but still fails locally)

on it... look's like libical isn't building its gir and vapi files

on master
```
$ tree ./result1-dev/share
./result1-dev/share
├── gir-1.0
│   ├── ICal-3.0.gir
│   └── ICalGLib-3.0.gir
└── vala
    └── vapi
        └── libical-glib.vapi
```

EDIT its because libical needs to be explicitly told to build them
