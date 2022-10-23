From: "DGollings" <DGollings@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python310Packages.playwright: fix path to firefox
Date: Sun, 23 Oct 2022 09:32:31 +0000
Message-ID: <197291.c1288065159@nixpkgs.nixlore.dev>
In-Reply-To: <197291@nixpkgs.nixlore.dev>
References: <197291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197291#issuecomment-1288065159
X-GitHub-Login: DGollings
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I get the same error, here's my working playwright config I was using until now:

https://github.com/DGollings/nix-playwright

It's a modified version of https://github.com/voidus/nix-playwright-poc

Heavily used, whilst waiting for the 'official' PR to be approved. Webkit doesn't work, but Firefox and Chromium do

If I were to guess, you're missing some patches https://github.com/microsoft/playwright/tree/main/browser_patches/firefox, but maybe its a better/simpler idea to patch the 'official' one instead of compiling our own?

Or maybe its simply missing a profile: https://github.com/microsoft/playwright/blob/main/browser_patches/firefox/preferences/playwright.cfg

I noticed before that Firefox looks weird whilst running in `--headed` mode, stuff like [Juggler] in the title for example
