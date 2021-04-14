From: "TredwellGit" <TredwellGit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chromium: 89.0.4389.114 -> 89.0.4389.128
Date: Wed, 14 Apr 2021 21:14:39 +0000
Message-ID: <119401.c819837358@nixpkgs.nixlore.dev>
In-Reply-To: <119401@nixpkgs.nixlore.dev>
References: <119401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119401#issuecomment-819837358
X-GitHub-Login: TredwellGit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approval of the diff.

Nixpkgs has issues with delivering security updates in a timely manner. Consider the approach of merging minor Chromium updates without testing then immediately triggering a Hydra evaluation. The channel will only advance if the test passes, the Chromium build will be in the cache faster, and the update will end up in a release channel sooner.

Alternatively, configure a Hydra jobset just for Chromium so that when the pull request is made it will be built by Hydra and can be tested sooner and hopefully be merged without needing to be rebuilt.

Also, can we assign additional people with merge permission to watch pull requests for Chromium updates? It has been hours since danielfullmer has confirmed that it works and this is for multiple vulnerabilities that are being actively exploited in one of the most high risk packages, yet it has not been merged.
