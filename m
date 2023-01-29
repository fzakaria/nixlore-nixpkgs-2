From: "Zahrun" <Zahrun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Latte-dock clicking on items does nothing
Date: Sun, 29 Jan 2023 21:18:38 +0000
Message-ID: <212828.c1407772354@nixpkgs.nixlore.dev>
In-Reply-To: <212828@nixpkgs.nixlore.dev>
References: <212828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/212828#issuecomment-1407772354
X-GitHub-Login: Zahrun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I figured out the issue is that latte-dock code fails to detect the version of plasma desktop.
For that they parse the output of `plasmashell -v`.
I made a dirty test with hardcoded value in https://github.com/Zahrun/nixpkgs/commit/9026c25a1beaecf01bf4b1057e3bcde6d136448d and https://invent.kde.org/aroun/latte-dock/-/commit/8635984b2e6f3dd7369a0fcbd23aa166866a024b which works around the issue.

What is the correct solution to have latte-dock detect the version of plasma? Does it not have access to plasmashell path?

Also I noticed that the command results in a segfault. Is that an issue?
```
[aroun@nixos:~]$ plasmashell -v
plasmashell 5.26.4
Segmentation fault (core dumped)
```
