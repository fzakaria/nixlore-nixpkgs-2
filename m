From: "LuigiPiucco" <LuigiPiucco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: steam: Proton 5.13 does not launch because of steam runtime
Date: Tue, 02 Feb 2021 19:44:52 +0000
Message-ID: <100655.c771926888@nixpkgs.nixlore.dev>
In-Reply-To: <100655@nixpkgs.nixlore.dev>
References: <100655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/100655#issuecomment-771926888
X-GitHub-Login: LuigiPiucco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `strings /run/current-system/sw/etc/ld.so.cache | grep libstdc++.so` does not return anything. is that intentional?

Oh, that's the problem. It should contain `libstdc++.so`, yes. I think I forgot to say steam is supposed to be added with the config option `programs.steam.enable = true;`, just adding Steam to the environment packages won't add `libstdc++` to the cache, nor pull in proprietary drivers.

I think I said it in the first attempt, and forgot to mention it again on this one.
