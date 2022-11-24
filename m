From: "Mathnerd314" <Mathnerd314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] noto-fonts-lgc-plus: init at 20201206-phase3
Date: Thu, 24 Nov 2022 03:08:18 +0000
Message-ID: <201951.c1325893020@nixpkgs.nixlore.dev>
In-Reply-To: <201951@nixpkgs.nixlore.dev>
References: <201951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201951#issuecomment-1325893020
X-GitHub-Login: Mathnerd314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Could you agree with this strategy or do you think this PR should be drastically changed to implement one of the approaches you mentioned?

Well, my preferred setup is one where full Unicode coverage is provided. Noto was designed for "no tofu" and I don't want a situation where [List of Egyptian hieroglyphs](https://en.wikipedia.org/wiki/List_of_Egyptian_hieroglyphs) doesn't display properly or a friend can't borrow my computer to load his foreign-language website. So ideally a solution would preserve Unicode coverage. The fontconfig unification trick is indeed a bit cursed but Fedora has shipped it for the Droid fonts for years. So ideally you would work on unifying Noto the same way.

But I'm not going to force you. If you want to get this PR merged with the current approach I would say it's not impossible. NixOS is designed to be customizable and using a subset of Noto seems like a decent configuration. I could see it being used on some of the virtual KDE smoke tests for example, for a smaller closure size.

The main sticking point I see is changing the Plasma default font. Probably this will disrupt many users. @ttuegel is in charge of it, maybe he can weigh in. I would prefer to see a configuration switch which allows removing the default fonts or changing between noto-fonts-common and noto-fonts.
