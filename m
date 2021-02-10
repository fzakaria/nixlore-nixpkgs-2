From: "vobloeb" <vobloeb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: $SOURCE_DATE_EPOCH is always 1 if `src=` points to a local directory
Date: Wed, 10 Feb 2021 21:11:00 +0000
Message-ID: <112595.c777038932@nixpkgs.nixlore.dev>
In-Reply-To: <112595@nixpkgs.nixlore.dev>
References: <112595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/112595#issuecomment-777038932
X-GitHub-Login: vobloeb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The one that allows you to experience the caching issues. Or what is the actual motivation for keeping the timestamps?

The motivations is to make all `fetch*` consistent regarding to `preserve-timestamps` or `erase-timestamps`.
I would agree with any of these outcomes.
Choosing one reduces the chaos.

I just see `preserve-timestamps` superior, because it makes `$SOURCE_DATE_EPOCH` meaningful (timestamp of the newest of the source files https://github.com/NixOS/nixpkgs/blob/master/pkgs/build-support/setup-hooks/set-source-date-epoch-to-latest.sh, not "timestamp or 1 depending on your fetcher") and kills the year-1980 issue.
