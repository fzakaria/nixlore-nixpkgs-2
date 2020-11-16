From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pytest-testmon: skip broken tests
Date: Mon, 16 Nov 2020 09:26:40 +0000
Message-ID: <103786.c727853140@nixpkgs.nixlore.dev>
In-Reply-To: <103786@nixpkgs.nixlore.dev>
References: <103786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103786#issuecomment-727853140
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> If they're using semantic versioning, there would be no change in the API

Looks like they're not...

> I would not feel comfortable installing a test suite for which its own tests are failing.

I agree it's a pretty bad look

> How would you know the library is functioning as expected and bugs were not introduced between 1.0.2 and 1.0.3?

I manually inspected the test failures, and they are all failing because 1.0.3 does not contain the changes from the post-1.0.3 https://github.com/tarpas/pytest-testmon/commit/cfb7c2ded825c3d10843703023fdf02b7f8112cc commit, which seem backwards-compatible.

> Wouldn't it be better to wait for this issue to be sorted upstream before we included this (broken?) version in the nixpkgs?

That works for me as well, #103958
