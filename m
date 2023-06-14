From: "bbenne10" <bbenne10@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ronin: 2.0.1 -> 2.0.3
Date: Wed, 14 Jun 2023 11:53:33 +0000
Message-ID: <236278.c1591046866@nixpkgs.nixlore.dev>
In-Reply-To: <236278@nixpkgs.nixlore.dev>
References: <236278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236278#issuecomment-1591046866
X-GitHub-Login: bbenne10
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Note: Method 2 and 3 didn't worked. 

These (specifically the third, IMO) look like the exact right way to fix this problem. Are we sure that the installed file is actually properly patched? I have found `substituteInPlace` to be fickle in some cases. You can check by adding `cat lib/ronin/code/asm/program.rb; false` to the  `postPatch` hook. This will fail the build but will allow you to check the output of the `substituteInPlace` call (you could also use, say, `head` to get the right offset and check just the lines in question). I use this frequently for internal derivations to check if modifications I think I am making are taking effect (and often - they are not).
