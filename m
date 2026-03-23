From: "DavHau" <DavHau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tracking issue: remove overuses of `with lib;`
Date: Mon, 23 Mar 2026 07:01:52 +0000
Message-ID: <208242.c4108444367@nixpkgs.nixlore.dev>
In-Reply-To: <208242@nixpkgs.nixlore.dev>
References: <208242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/208242#issuecomment-4108444367
X-GitHub-Login: DavHau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Given this topic is more than 3 years old and there are `647 remaining items` I did not read, it seems like people care about this.
Yet, there is no CI check for this. Why?

I see uses of `with lib;` being pointed out as an issue in PR reviews, with a link to the current issue. This is a source of inefficiency, as this requires manual interaction by reviewers and also unnecessary churn on the contributors time.

I really think that the very first action of anti-pattern issues like `stop using xy`, should be to implement a CI check to prevent new code being committed using it, and making it efficient for authors to learn about occurrences and fix them.

By not doing this first, you just add yet another item to the very long list of things which reviewers and contributors need to watch out for and spend their valuable time on. This cannot be the goal.

Also while being in the midst of a refactoring effort, not having that check potentially allows new code being merged that adds more of the anti pattern you are currently working hard to remove.
