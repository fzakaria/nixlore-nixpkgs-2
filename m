From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] firefox: warn users that drmSupport=false argument does nothing
Date: Sat, 07 May 2022 12:36:34 +0000
Message-ID: <171929.c1120202511@nixpkgs.nixlore.dev>
In-Reply-To: <171929@nixpkgs.nixlore.dev>
References: <171929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171929#issuecomment-1120202511
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I understand the flag only sets the default runtime configuration these days, which can be overridden again from within about: config.

This is the whole problem.

`drmSupport`/`--disable-eme` is a compile-time setting.  When it was originally introduced, setting it to false gave you a firefox which lacked the ability to download DRM binary blobs.

Mozilla then removed the ability to do that.

Instead of alerting users with an error message indicating that they had removed this ability, they *silently redefined what it means*.  I absolutely think that this is shameful and am not afraid to say it.  However in a certain sense the commit messages in the nixpkgs repo speak for all the contributors, and I shouldn't ascribe my own take on the situation to the other contributors.  I have removed the text "Shame on Mozilla for silently ignoring this flag instead of, at     minimum, warning users that they have decided to stop responding to     it." from the commit message.

In any event, I don't think nixpkgs should do the same thing Mozilla did.

Besides, what's the point of having a compile-time option in that case?  A compile-time flag to set the default value of a runtime option?  Really?  I can't think of any other examples of those anywhere in nixpkgs... I'd be shocked if there were any of them in packages as widely-used as a web browser.

And it's totally inconsistent with the nixpkgs naming scheme, where `fooSupport` means *compiled with* support for *foo*.  Which is not surprising, because when `drmSupport` was introduced, *that's what it meant*.
