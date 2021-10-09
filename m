From: "thoughtpolice" <thoughtpolice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ntpd needs clock_adjtime in seccomp.patch
Date: Sat, 09 Oct 2021 14:51:15 +0000
Message-ID: <140996.c939309318@nixpkgs.nixlore.dev>
In-Reply-To: <140996@nixpkgs.nixlore.dev>
References: <140996@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/140996#issuecomment-939309318
X-GitHub-Login: thoughtpolice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There have been multiple reported regressions introduced by NTP's seccomp "support" over the years, e.g. #38627 and #49563, now this, and several others I'm sure we're missing. While it's hilarious for me (a lazy maintainer) to say so, I'm getting a bit tired of it.

Out of curiosity since this seems like a trend, I note that the patch for this original change in glibc was from 2019. Why did it take this long for this to percolate downstream, and why is there not an ntp patch for it already upstream? I did not find a historical answer to this, but I suspect no concrete one exists; it's probably a number of things leading to this. Either way, it isn't ideal for an almost 2-year old patch to suddenly be busting an extremely common daemon.

Let's also look at the seccomp filter itself: it basically enables [every single useful system call you can think of off your head](https://github.com/ntpsec/ntpsec/blob/4490b839cd5a83544b0d0fcf833eab69434c76b5/ntpd/ntp_sandbox.c#L293), including some that seemingly have no reason at all for being here. You can do everything with this syscall list from write reverse-proxies to normal open/read/write/close on files. On top of that, from glancing at the [NTP CVEs](https://www.cvedetails.com/vulnerability-list/vendor_id-2153/NTP.html), I cannot see a single security flaw that would have been mitigated by this filter in any way. But I might have missed something.

Finally, [an actual report summarizing a set of security audits among NTP implementations](https://www.coreinfrastructure.org/blogs/securing-network-time/) didn't have much to say in support of NTPd, either. The actual award would go to chrony, which on top of that, also supports NTS (like ntpsec) and even supports features like PTP for highly accurate virtualized clocks, in addition to its normal time keeping duties being more accurate, too.

My actual inclination, in light of all this, **is not to add another patch to `ntpd`, it's to turn off seccomp support for ntpd entirely, and in the long run, deprecate and remove all alternatives in favor of chrony**. Users who want to sport their own favorite-flavour NTP daemon can handle these issues on their own.
