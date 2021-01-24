From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dcrwallet: 1.5.1 -> 1.6.0
Date: Sun, 24 Jan 2021 01:49:01 +0000
Message-ID: <110462.c766273862@nixpkgs.nixlore.dev>
In-Reply-To: <110462@nixpkgs.nixlore.dev>
References: <110462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110462#issuecomment-766273862
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

EDIT: Seems to be caused by the fact that the commit (somehow) has 1000 statuses (https://docs.github.com/en/rest/reference/repos#statuses). However, looking at the `statuses` API (https://api.github.com/repos/NixOS/nixpkgs/statuses/61857213718ea3fccba94747ad46343a5323d436), it seems there are only ~~29~~ 30 (oops, zero-indexed)... I don't know how they count this.

This can probably be worked around by force-pushing the commit. I'll probably ask someone somewhere how to determine if a commit has reached that 1000 status limit so we can add some logic to ofborg... Will look into this more tomorrow.

---

EDIT2: Submitted a ticket. We'll see what happens. Unless this update is urgently necessary, it would be nice to not use my previously-suggested force-push workaround, to keep the PR state as it was when the issue occurred. Might help GitHub Support debug. Though, they might have a "time machine" that makes this carefulness unnecessary, but 🤷

---

EDIT3: They got back to me (relatively quickly... pleasantly surprised) and apparently the API only shows 30 statuses per page. Using `?per_page=100&page=11` demonstrates how the `grahamcofborg-eval` context does indeed have 1000 statuses attached. At this time, I don't think there's any way to fix this in ofborg, because the cause is as clear as dirt. Just gonna force-push.
