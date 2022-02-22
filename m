From: "rapenne-s" <rapenne-s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] steam: many fixes
Date: Tue, 22 Feb 2022 13:21:47 +0000
Message-ID: <157907.c1047791455@nixpkgs.nixlore.dev>
In-Reply-To: <157907@nixpkgs.nixlore.dev>
References: <157907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157907#issuecomment-1047791455
X-GitHub-Login: rapenne-s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nice! I have a complicated setup with an external nvidia GPU, I can play with laptop screen using nvidia prime, with display connected on the eGPU a simple nvidia driver and display or using the integrated laptop GPU, I use the nixos specialization to choose what setup I want at boot.

A few days ago (didn't bisect), Steam proton game stopped working with nvidia prime. With this PR, problem is solved and my 3 different setup still work fine.

However, I found 2 issues with steam itself:

1. right clicking on the systray icon is doing nothing, in the steam console output I can see `(steam:2941): LIBDBUSMENU-GLIB-WARNING **: 14:11:50.198: About to Show called on an item wihtout submenus.  We're ignoring it.` everytime I right click. I'm on Plasma
2. the steam .desktop file to start steam from menu is using `/usr/bin/steam` as a command but it doesn't exist
