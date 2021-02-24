From: "Olical" <Olical@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Dwarf Fortress 0.47.04 -> 0.47.05
Date: Wed, 24 Feb 2021 13:52:38 +0000
Message-ID: <112698.c785090219@nixpkgs.nixlore.dev>
In-Reply-To: <112698@nixpkgs.nixlore.dev>
References: <112698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/112698#issuecomment-785090219
X-GitHub-Login: Olical
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So I ended up tinkering over lunch and got v0.47.05 to run (with dfhack, twbt etc too) and the core game seems okay. `dwarftherapist` doesn't seem to like the memory map which is a little concerning, but that _seems_ to be the only issue so far (despite being a bad one).

```
Using /home/ollie/.local/share/dwarftherapist as Dwarf Therapist overlay directory.
2021-Feb-24 13:49:25.963 INFO	core	Dwarf Therapist "41.2.1" starting normally. [../src/dwarftherapist.cpp:211] (setup_logging)
2021-Feb-24 13:49:25.963 INFO	core	Runtime QT Version 5.15.2 [../src/dwarftherapist.cpp:212] (setup_logging)
2021-Feb-24 13:49:25.964 INFO	core	opening layout "/home/ollie/.local/share/dwarftherapist/memory_layouts/linux/v0.47.05_linux64.ini" [../src/memorylayoutmanager.cpp:59] (reload)
2021-Feb-24 13:49:25.965 INFO	core	adding valid layout "v0.47.05 linux64" checksum: "0x7c59bfe5" SHA: "ff50f95ca989270cf70202e90b6a7103ba16ff1f" [../src/memorylayoutmanager.cpp:70] (reload)
2021-Feb-24 13:49:25.965 INFO	core	opening layout "/home/ollie/.nix-profile/share/dwarftherapist/memory_layouts/linux/v0.47.05_linux64.ini" [../src/memorylayoutmanager.cpp:59] (reload)
2021-Feb-24 13:49:25.966 INFO	core	adding valid layout "v0.47.05 linux64" checksum: "0x7c59bfe5" SHA: "ff50f95ca989270cf70202e90b6a7103ba16ff1f" [../src/memorylayoutmanager.cpp:70] (reload)
fish: “dwarftherapist” terminated by signal SIGSEGV (Address boundary error)
```

My main question is: If I can solve this issue and everything is working okay, should I submit multiple PRs for each component or just one PR for the entire dwarf fortress directory?

I feel like one PR makes sense since these modules depend on each other pretty tightly.
