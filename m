From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] maintainers/scripts/haskell/hydra-report.hs: init
Date: Sat, 08 May 2021 10:53:45 +0000
Message-ID: <121713.c835290952@nixpkgs.nixlore.dev>
In-Reply-To: <121713@nixpkgs.nixlore.dev>
References: <121713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121713#issuecomment-835290952
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I wasn't actually following the decision very closely about enabling the darwin and aarch64 builds, so I don't really understand what the effects would be of running this script in a state where Hydra has finished all the x86 builds, but has not yet finished all the aarch64 builds. Would the `print-maintainers` subcommand from `hydra-report.hs` still make sense? I guess the `mark-broken-list` would still make sense though, right (since it is only currently looking at x86)?
> 
> I meant to ask about this at some point, but as a maintainer, I'm not actually sure what my responsibility would be for things that fail to build on aarch64, but succeed on x86. Do we have some script that automatically marks `unsupported-platforms` for things that build on x86, but fail to build on aarch64?

Nope. Nothing in that department has really been decided. My default until now is: Let’s proceed with the same policies as before but with more information. (i.e. we are welcome to fix darwin and arm, but allowed to ignore it.) `mark-broken-list` focuses on x86 right now so it’s not affected, also running `print-maintainers` with unfinished darwin jobs is not a big issue. There will just be :hourglass_flowing_sand: at the point indicating that job. (But a job will just not be displayed in any list if it only has successes and unfinished states.)

Of course we could consider doing this differently. We could e.g. only mark a build broken if it is broken on all platforms and remove supported platforms if it is only broken on some. Then we could proceed and propagate the dont-distribute state based on the platform. A lot of that is probably automatable but I am hesitant to put it on my todo-list.
