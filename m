From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: picard records chromaprint's store path in its INI file but doesn't update that path when chromaprint changes
Date: Fri, 28 Aug 2020 04:40:08 +0000
Message-ID: <96199.c682320809@nixpkgs.nixlore.dev>
In-Reply-To: <96199@nixpkgs.nixlore.dev>
References: <96199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/96199#issuecomment-682320809
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The question is whether upstream deliberately wanted to hardcode the fpcalc path or whether that was just the quick'n'dirty way to achieve the desired outcome.

Yea it's a bit peculiar why they did it. Another option which might be accepted upstream, would be to patch it so that it'll read an env var for the value of this config variable. So if it starts up in an environment including say `PICARD_FPCALC=/my/fpcalc/bin/fpcalc`, it'll use that no matter what the config says. With this patch it'd enable us to patch our expression to add that env var with the proper value to the wrapper.
