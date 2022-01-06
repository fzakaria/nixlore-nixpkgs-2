From: "lostnet" <lostnet@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] spidermonkey_68: drop
Date: Thu, 06 Jan 2022 21:19:10 +0000
Message-ID: <153451.c1006942273@nixpkgs.nixlore.dev>
In-Reply-To: <153451@nixpkgs.nixlore.dev>
References: <153451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153451#issuecomment-1006942273
X-GitHub-Login: lostnet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe it would make sense to remove js support in libproxy outside of darwin since it doesn't build anyway.

- It is misleading since it doesn't do anything.
- If the prediction that the next version supports esr78 is right, it is already out of esr maintenance.
- If the reference is optimistically changed to esr91 it will add a lot of build dependencies for esr updates in the interim for something non-functional.
- The Duktape pacrunner is already integrated so it should be evaluated and might be the better choice when the next version releases.
