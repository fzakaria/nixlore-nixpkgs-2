From: "panicgh" <panicgh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Confusion about Lebanon DST change in tzdata-2023b
Date: Mon, 27 Mar 2023 01:08:28 +0000
Message-ID: <223323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/223323
X-GitHub-Login: panicgh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

There is confusion about the recently announced daylight savings time changes in Lebanon. We have the latest tzdata-2023b with the contested DST postponing in staging (#222895) and staging-22.11 (#223223). We should ensure that it does not reach the master/release-22.11 branches until there is clarification from upstream (and Lebanon).

Upstream [recommends](https://mm.icann.org/pipermail/tz/2023-March/032767.html)
> In short: stick with 2023a for now, and tomorrow [Monday, 2023-03-27] let's see.

I'm not sure what exactly to do. Either revert the 2023b commits to prevent them from reaching master/release-22.11, or just make sure staging/staging-22.11 don't get merged into the -next branches as long as the DST situation is unclear.

### Context

tzdata-2023a was [released](https://mm.icann.org/pipermail/tz-announce/2023-March/000077.html) regularly on Wednesday 2023-03-22. On Thursday, the Lebanese government announced that the spring forward planned for midnight between Saturday/Sunday 2023-03-25/26 will be postponed to April. Upstream [released](https://mm.icann.org/pipermail/tz-announce/2023-March/000078.html) 2023b on Friday 2023-03-24 to reflect this change.

However, the decision to delay DST is [contested](https://mm.icann.org/pipermail/tz/2023-March/032752.html) in Lebanon as many institutions (banks, universities, ...) couldn't implement it in time.

### Notify maintainers

@ajs124 @fpletz 

@mweinelt @Mindavi (merged the PRs)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/223323
