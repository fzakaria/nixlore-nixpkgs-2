From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: github-actions executable updated itself
Date: Tue, 16 Aug 2022 18:03:46 +0000
Message-ID: <187009.c1216974464@nixpkgs.nixlore.dev>
In-Reply-To: <187009@nixpkgs.nixlore.dev>
References: <187009@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/187009#issuecomment-1216974464
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For what it's worth: according to [GitHub's documentation on the subject](https://docs.github.com/en/actions/hosting-your-own-runners/autoscaling-with-self-hosted-runners#controlling-runner-software-updates-on-self-hosted-runners), and my [perusing of the code](https://github.com/actions/runner/blob/f9c2bf1dd72541bf039c3c5fa4129814181ca261/src/Runner.Worker/JobRunner.cs#L214-L259), this behavior does not seem intentional, and the `--disableupdate` flag should work as we expect it to (and not bypassed after 30 days). My rationale for this is that the runner wouldn't include a whole "warn if runner is out-of-date" flow, if upstream wanted the flag to just be bypassed in that case.

@aanderse Can you reliably reproduce this? If so, we should probably file a bug upstream.
