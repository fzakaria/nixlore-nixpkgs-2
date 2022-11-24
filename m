From: "laalsaas" <laalsaas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] noto-fonts-lgc-plus: init at 20201206-phase3
Date: Thu, 24 Nov 2022 07:38:46 +0000
Message-ID: <201951.c1326063120@nixpkgs.nixlore.dev>
In-Reply-To: <201951@nixpkgs.nixlore.dev>
References: <201951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201951#issuecomment-1326063120
X-GitHub-Login: laalsaas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Could you agree with this strategy or do you think this PR should be drastically changed to implement one of the approaches you mentioned?
> 
> Well, my preferred setup is one where full Unicode coverage is provided. Noto was designed for "no tofu". So ideally a solution would preserve Unicode coverage.

Well, full unicode coverage is not affected for the existing `noto-fonts` package. (Though it admitedly is for those who only have installed Noto by using the plasma module)

> The main sticking point I see is changing the Plasma default font. Probably this will disrupt many users. @ttuegel is in charge of it, maybe he can weigh in. I would prefer to see a configuration switch which allows removing the default fonts or changing between noto-fonts-common and noto-fonts.

I'd argue that installing only `noto-fonts-common` would be the more sane default, but i can clearly see that it's problematic to change defaults towards removing functionality, esspecially when these defaults are already in use by thousands of users, who never bothered to look what's going on under the hood. The easiest approach would be to expose an option `plasma5.notoFontPackage`, which by default is set to `pkgs.noto-font`, but the user can easily set this to `pkgs.noto-fonts-common`. This would be relatively trivial, but I doubt that it would get widespread use.

Here is another, a little more tricky approach which I'm currently working on: Detecting the locale of the user, as well as all of their `i18n.supportedLocales`, and then installing exactly the fonts needed for these locales (plus maybe those already listed in `noto-fonts-common`, to ensure you can display latin letters, which is essential for non-translated programs, as well as nix code). i.e. Noto Sans Arabic for ar_AE, and so on. What do you think about making use of this mechanism in the plasma module? I think that it would disrupt least users, and those who really want full unicode coverage can still get it by putting `noto-fonts` in their `fonts.fonts`. However, this will take me a while, since I'll have to examine all the noto fonts in regard of which unix-locale they fit into.
