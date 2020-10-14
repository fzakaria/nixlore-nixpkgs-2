From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stale bot: TL;DR
Date: Wed, 14 Oct 2020 04:10:52 +0000
Message-ID: <100462.c708144150@nixpkgs.nixlore.dev>
In-Reply-To: <100462@nixpkgs.nixlore.dev>
References: <100462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100462#issuecomment-708144150
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have nothing against making long text shorter where possible, or improving formatting, but this PR currently also makes some changes I consider regressions:

* It removes some actionable advice (what to do when a maintainer approved your change, how to use `git blame` to find somebody relevant). That info seems very useful for newcomers; the new text appears to assume that you know all of that already.
* It changes the criterion of when to close issues, from a

    > checking if the issue is still valid. If it isn't, please close it.

  clear determination that the issue is invalid, to `If this might still be an issue, but you [one of many people pinged by the bot] don't have a vested interest in promoting it's resolution, please consider closing it while encouraging others to take over and reopen an issue if they care enough`.

  First, this weakens the condition on closure; with this new text, it suggests that any of the pinged people can determine that they themselves don't have a vested interest promoting the resolution, and thus close it. This is bad, because if the issue is, "XYZ is isn't working", then the issue should _not_ be closed when somebody loses interest in making it work, but only when XYZ is working again, or if software XYZ became obsolete.

  Second, it encourages a new mode of "well just close the issue for now even though it's still an issue, and suggests others can reopen it if they feel like it". This is a strong change from what the bot suggested so far.
