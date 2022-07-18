From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] lib/types: add `number`
Date: Mon, 18 Jul 2022 08:42:00 +0000
Message-ID: <181834.c1186927386@nixpkgs.nixlore.dev>
In-Reply-To: <181834@nixpkgs.nixlore.dev>
References: <181834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181834#issuecomment-1186927386
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> How about instead extending the float type to also accept integers and automatically convert them to floats? Integers are a subset of floats after all

Had that in mind too, it's probably better. We can add a check to warn/throw on leaky conversions.

The other option is to make `float` accept ints, *without* converting. Strictly speaking it breaks the contract, but practically speaking, would anyone care? As far as I can tell, ints quack like floats except for `isFloat`.

> the natural numbers, extended with 0

Blocked. /j
