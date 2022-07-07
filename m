From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/i18n: don't build all supportedLocales by default
Date: Thu, 07 Jul 2022 12:11:04 +0000
Message-ID: <177318.c1177509999@nixpkgs.nixlore.dev>
In-Reply-To: <177318@nixpkgs.nixlore.dev>
References: <177318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177318#issuecomment-1177509999
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> No, that’s not how that works.

If someone is presenting me a working code solution to a problem I think it is very reasonable to ask them to create a PR with that. The other option I would have would be to commit it as my own and then ask the same person to test their own code which is a bit weird.

> You can’t break other people’s systems and then tell them to fix it themselves.

That is wrong. Every change has the potential to break something somewhere in some combination of the infinity of potential system combinations. We can only consider so much when doing a change. That's why I wrote a changelog entry because I knew before that if people relied silently on other locales their setup would break. There is just no other way to not break this. I and two reviewers didn't think about ``extraLocaleSettings`` or ``eo`` and only almost two weeks later we noticed that some things break.

Also my time is not infinite and between real life and other work and projects I might only find time to do this in a few days in which the fix could have been already be commited, merged and be on unstable.

> So we should revert this and reevaluate.

Instead of hastily reverting changes and later reverting the revert, we should first consider if a small addition/change of code fixes those use cases or people need to adopt their config and explicitly mention a locale. 

> Like, for example, not generating `C.UTF-8` by default shows that there is a fundamental gap in understanding here.

First of all, I know how locales work and the special meaning behind c.utf-8.

Then this must have been broken for a good amount of time in the minimal profile which is used in containers similar to ``environment.noXlibs``.

---

Now back to fixing this instead of doing discussions.

First of all a big thanks to @gravndal for the two PRs fixing the situation when more complex settings are used. I'll really appreciate it.

Also regarding to #179486 : This must have been always broken but since we generated all locales by default this was never noticed. So to say we unconvered more bugs with this change that where always there.

Then why I didn't notice this while testing: I had ``C.UTF-8`` set in ``i18n.supportedLocales`` so I couldn't. Happens when your configuration is multiple thousand lines long. Going to fix that in a PR right now.
