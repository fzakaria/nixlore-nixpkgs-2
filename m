From: "tomberek" <tomberek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: parallel: please remove or fix
Date: Sat, 23 Jan 2021 18:58:39 +0000
Message-ID: <110584.c766161276@nixpkgs.nixlore.dev>
In-Reply-To: <110584@nixpkgs.nixlore.dev>
References: <110584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/110584#issuecomment-766161276
X-GitHub-Login: tomberek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Citation Nag
There is some precedence in packages like Minecraft where the EULA agreement is a specific option that the Nix user must switch from the default to true. Something like that for the "--will-cite" wrapper is the equivalent. (as @Profpatsch mentioned)

## GPLv3, required/optional

From https://www.gnu.org/software/parallel/parallel_design.html
```
As the request for citation is not a legal requirement this is acceptable under GPLv3 and cleared with Richard M. Stallman himself. Thus it does not fall under this: https://www.gnu.org/licenses/gpl-faq.en.html#RequireCitation
```

This seems pretty definitive.

## Buggy and replacements
GNU Parallel is far better and has more features than any alternative I've come across (i've tried many of them, did a lot of ecosystem exploration). Its primary drawback is the high startup time per job; 10ms per job. It's fine to use moreutils-parallel for simple internal scripting uses in nixpkgs, but for day-to-day usage GNU Parallel is far superior.

## Conclusion
I've worked with the package as well as with upstream, would be willing to help coordinate/implement a solution.
