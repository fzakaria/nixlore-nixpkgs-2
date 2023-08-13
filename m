From: "euank" <euank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] anki: switch to using qt5
Date: Sun, 13 Aug 2023 08:40:31 +0000
Message-ID: <248367.c1676283234@nixpkgs.nixlore.dev>
In-Reply-To: <248367@nixpkgs.nixlore.dev>
References: <248367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248367#issuecomment-1676283234
X-GitHub-Login: euank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the info @dae, appreciated!

Thinking about it a little more, I think the right thing to do is:

1. Update the nixpkgs anki package into 'anki_qt5' and 'anki_qt6', with `anki = anki_qt6` as the default. This matches the upstream linux anki download page (both are available, qt6 is default)
2. Figure out what the real qt6 issue is here. I'm still suspicious that it's somewhere in nixpkgs's packaging of python-qt packages, not in the anki codebase itself nor in this specific package, but wherever it is, understanding that sounds like it's worth doing

I can update this PR to do 1 if other people think it's worth having two packages, which also has the benefit of giving people a workaround for the preferences bug.

I'll do more investigation into the underlying bug in the associated issue (#248357) when I have time.
