From: "starcraft66" <starcraft66@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Darwin Application Launcher creation expression
Date: Thu, 11 Nov 2021 16:25:00 +0000
Message-ID: <131891.c966439817@nixpkgs.nixlore.dev>
In-Reply-To: <131891@nixpkgs.nixlore.dev>
References: <131891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131891#issuecomment-966439817
X-GitHub-Login: starcraft66
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Not true, .desktop launchers work on other Unices (FreeBSD, etc.)

Sorry, I used the wrong terminology. I just mean that macOS doesn't follow the freedesktop.org spec and that applications might create desktop entries with command-line arguments incompatible with macOS for example.

I haven't taken a look but I'm sure some applications also create DALs using their own build system just like they do for .desktop files. I think a good first approach would be what was proposed above:

1. Determine if the derivation's build has already created a DAL and just use that.
2. Determine if the derivation's build has already created a .desktop entry and template a DAL from it.
3. Allow derivations to manually create a DAL with `makeDarwinApplication` (if it is a darwin-only application?)
