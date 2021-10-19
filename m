From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/31] picom-next: init at vNext
Date: Tue, 19 Oct 2021 15:24:42 +0000
Message-ID: <142171.c946837071@nixpkgs.nixlore.dev>
In-Reply-To: <142171@nixpkgs.nixlore.dev>
References: <142171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142171#issuecomment-946837071
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This fork doesn't seem to have any commits that are not already available on upstream's `next` branch: ![2021-10-19_12-12-29-screenshot](https://user-images.githubusercontent.com/844343/137939650-7d7ef38f-2ba4-4955-8073-147af62fc67d.png)
> 
> If the idea is to have a another package just to get this feature, wouldn't it be better to have a `picom-next` package using upstream's `next` branch as source instead? I really don't see much value in packaging this fork as-is.

Still, even packaging `picom-next` separately I have some mixed feelings considering that eventually we should have a new released `picom` that includes all features from `next`. However there is also the fact  that the last release was on 2020-10-24 though, so quite a long time ago.

 Anyway, duplicating the code just to add a fork seems silly. Maybe we could simply do a `overrideAttrs` directly on `all-packages` adding `picom-next`, and eventually when a new version of picom is released we could alias `picom-next = picom;`.
