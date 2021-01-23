From: "rkoe" <rkoe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: parallel: please remove or fix
Date: Sat, 23 Jan 2021 19:42:40 +0000
Message-ID: <110584.c766168056@nixpkgs.nixlore.dev>
In-Reply-To: <110584@nixpkgs.nixlore.dev>
References: <110584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/110584#issuecomment-766168056
X-GitHub-Login: rkoe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ### Citation Nag
> 
> There is some precedence in packages like Minecraft where the EULA agreement is a specific option that the Nix user must switch from the default to true. Something like that for the "--will-cite" wrapper is the equivalent.

No, this is different. GNU parallel wants to use GPLv3 -- and GPLv3 does not allow further requirements or an additional EULA. And it's also not allowed to require the user to confirm additional, GPLv3-violating conditions.

If GNU parallel would use a different licence, which allows such additional requirements, then this bugreport would not exist.

> ## GPLv3, required/optional
> 
> From https://www.gnu.org/software/parallel/parallel_design.html
> 
> ```
> As the request for citation is not a legal requirement this is acceptable under GPLv3 and cleared with Richard M. Stallman himself. Thus it does not fall under this: https://www.gnu.org/licenses/gpl-faq.en.html#RequireCitation
> ```
So, I can add any additional requirements to GPL-programs, as long as I say "oh, by the way it's not a legal requirement -- but of course, it's required"?
Sorry, but if it's not a requirement, it should not try to tell the user that it's a requirement.

> ## Buggy and replacements
> 
> GNU Parallel is far better and has more features than any alternative I've come across

Yes, it has more features. But this also makes it very complex -- and it doesn't even get quoting right (!).

> ## Conclusion
> I've worked with the package as well as with upstream, would be willing to help coordinate/implement a solution.

Glad to hear. I would be happy with every solution, which does not try to fool the user.
