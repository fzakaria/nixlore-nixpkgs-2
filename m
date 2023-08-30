From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/bind: use composable service config options
Date: Wed, 30 Aug 2023 15:27:26 +0000
Message-ID: <252368.c1699395022@nixpkgs.nixlore.dev>
In-Reply-To: <252368@nixpkgs.nixlore.dev>
References: <252368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252368#issuecomment-1699395022
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For some context on why I made this PR, in my configuration I allow dynamic DNS updates (so that I can use ACME to get certificates using DNS-01 challenges). I also have my system configured to overwrite my zone files with static versions with a service that runs just before bind starts up. This caused issues for me because bind would complain about the journal not matching the zone file. Because of this, I want to run `rndc thaw` as `preStop` and `rndc freeze` as `postStart`, so that when bind is not running I can freely overwrite the zone file without worrying about the journal.

I set the merge target as `master`, but I would greatly appreciate if these changes could be back-ported to stable 23.05 or 23.11.
