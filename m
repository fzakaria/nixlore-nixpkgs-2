From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tests/{sway,cage,cagebreak}: Fix the tests on aarch64-linux
Date: Thu, 27 May 2021 19:01:30 +0000
Message-ID: <124688.c849868189@nixpkgs.nixlore.dev>
In-Reply-To: <124688@nixpkgs.nixlore.dev>
References: <124688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124688#issuecomment-849868189
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Synthetica9 I had some time to look into this and it seems like my other PR (#124583) was too rushed... :o Sorry about that!

Fixing the test on AArch64 turned out to be much simpler than I thought/expected. I guess now the question is again what to do about `i686-linux`. I wouldn't notice if the test breaks on `i686-linux` and ofborg doesn't run it there as well so it likely doesn't add much value but then again using `handleTest` in the code seems cleaner. Not sure if there's a way to run `i686-linux` tests on `x86_64-linux` without cross-compilation (executing the code natively should obviously be possible; `pkgsi686Linux.nixosTests.sway` would've been too nice... :D; oh, wait, I forgot to re-enable the test for that platform... :facepalm: ), that would make the decision easier (I e.g. don't know if this PR breaks the test on that platform or not). I'm having some difficulties with that decision, do you have an opinion? :D
