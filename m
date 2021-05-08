From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] maintainers/scripts/haskell/hydra-report.hs: init
Date: Sat, 08 May 2021 09:23:32 +0000
Message-ID: <121713.c835239302@nixpkgs.nixlore.dev>
In-Reply-To: <121713@nixpkgs.nixlore.dev>
References: <121713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121713#issuecomment-835239302
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

First thanks for the effort! Both changes seem very sensible.

Oh, man. Why 1.5h? For me a successful run of the script takes 33 minutes, what already seems much to high.
So the issue here is this. `req` already has a retry logic. According to [the documentation](https://hackage.haskell.org/package/retry-0.8.1.2/docs/Control-Retry.html#t:RetryPolicyM)
it retries 5 times with 50ms gaps.
What retry policy do you recommend?

I have the feeling a good additional idea would be to cache builds locally on disk so that you can a) resume fetching later without loosing progress and b) don‘t need to refetch all builds when fetching a new evaluation.

**Edit:** While I dread the feature creep and additional logic going into this. I think it’s mandatory from a politeness perspective seeing that hydra is a shared resource.

My best explanation for your much increased request time is network delay (I guess hydra is in Europe?). But if this is really so much network bound we should consider running a few requests concurrently.
