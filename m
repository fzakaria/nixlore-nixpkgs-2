From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Dangerous race conditions and non-atomic procedures in luksroot.nix HMAC-SHA1 procedure leads to data loss
Date: Thu, 12 Jan 2023 17:36:50 +0000
Message-ID: <210329.c1380769028@nixpkgs.nixlore.dev>
In-Reply-To: <210329@nixpkgs.nixlore.dev>
References: <210329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/210329#issuecomment-1380769028
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> But no matter what we do, it seems like this code will always be destined to lose user data

Only lose the ability to boot, right? You did say manual recovery was possible.
Can't we make the boot process detect this scenario and recover automatically? It could be tested by "configuring" the script to insert an `exit 1` or worse at that critical moment.
