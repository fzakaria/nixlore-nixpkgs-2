From: "keysmashes" <keysmashes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Obsidian depends on an electron version that is EOL
Date: Sat, 12 Feb 2022 16:19:42 +0000
Message-ID: <158956.c1037279931@nixpkgs.nixlore.dev>
In-Reply-To: <158956@nixpkgs.nixlore.dev>
References: <158956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/158956#issuecomment-1037279931
X-GitHub-Login: keysmashes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

unfortunately this appears to be the case in the official packages too; `process.versions.electron` in the devtools of the appimage for 0.13.23 is `13.6.2`.

there's a pre-release, [0.13.24](https://github.com/obsidianmd/obsidian-releases/releases/tag/v0.13.24), on github, which ships with electron 16.0.8, so presumably this can be fixed once that's released. it would be ideal if that could be backported to 21.11 – there's one breaking change I can see in the release notes (in 0.13.8, "Breaking change: the `data-task` css class has been moved to the line element, rather than being on each piece of ``."), and maybe one other potentially-breaking change (0.13.17, "Heads up to theme developers: the `.list-bullet` CSS has been reworked. It will now keep the original character and superimpose the dot using the `:after` pseudo-element."), but otherwise the version of obsidian in stable nixpkgs will depend on an EOL electron until 22.05 releases.
