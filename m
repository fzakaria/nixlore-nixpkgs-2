From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fix picard crash: use consistent qt5 version
Date: Wed, 07 Oct 2020 13:52:57 +0000
Message-ID: <99465.c704951291@nixpkgs.nixlore.dev>
In-Reply-To: <99465@nixpkgs.nixlore.dev>
References: <99465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99465#issuecomment-704951291
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I do not know what version is best used for the set, or why 5.14 was chosen at the time. Investigating now, It seems it was done because of feedback here [#97586 (comment)](https://github.com/NixOS/nixpkgs/pull/97586#discussion_r487842915).

This is a disastrous example of a common bad habit in Nixpkgs - not committing to updates fully.[1](https://discourse.nixos.org/t/nixpkgs-policy-regarding-libraries-available-in-multiple-versions/7026/3)

Nixpkgs wouldn't have progressed anywhere if updates would have been blocked like that forever. How long did we expect to leave that override there? The fact that it's breaking packages is only a side effect of the real issue. The issue is that a common dependency is updated, and it's natural for the update to break other packages, but after [someone cries](https://github.com/NixOS/nixpkgs/pull/97586#discussion_r487842915) "Hey this broke this and that for me :sob:" we block the update for everyone. The natural thing to do is to fix these packages individually and not block the update for a whole set!

Tremendous efforts are needed if such commits stay for long, examples include https://github.com/NixOS/nixpkgs/pull/89264 & https://github.com/NixOS/nixpkgs/pull/89731 & https://github.com/NixOS/nixpkgs/pull/86808 .
