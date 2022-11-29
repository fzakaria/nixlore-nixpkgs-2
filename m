From: "Mathnerd314" <Mathnerd314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] noto-fonts-lgc-plus: init at 20201206-phase3
Date: Tue, 29 Nov 2022 22:48:36 +0000
Message-ID: <201951.c1331417781@nixpkgs.nixlore.dev>
In-Reply-To: <201951@nixpkgs.nixlore.dev>
References: <201951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201951#issuecomment-1331417781
X-GitHub-Login: Mathnerd314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry for late response, been sick the past week and of course it was Thanksgiving.

I think you should add a noto-fonts-uncommon package (or better name), so that the packages are a partition of the fonts like so:
```
                        weights

                     KDE      others
                   ┌─────────┬──────┐
           Latin   │common   │      │
           Greek   │         │      │
           Cyrillic│         │      │
languages          ├─────────┤extra │
           Hebrew  │         │      │
           Tamil   │uncommon │      │
           190 more│         │      │
                   └─────────┴──────┘
```


I think the font detection thing sounds a bit suspicious as the idea of NixOS is to have declarative configuration and magically detecting fonts goes against that. At best you could do a switch for plasma, which defaults to some logic based on `i18n.defaultLocale`  / `i18n.supportedLocales`, and use that to decide if -uncommon should be installed. I think doing per-locale packages would be overkill.
