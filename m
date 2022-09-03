From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] chromium: added patch for declarative extension installation
Date: Sat, 03 Sep 2022 11:08:52 +0000
Message-ID: <188086.r1095492104@nixpkgs.nixlore.dev>
In-Reply-To: <188086@nixpkgs.nixlore.dev>
References: <188086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188086#pullrequestreview-1095492104
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

I thought a bit more about this and my current conclusion is that I don't really want this change (as it adds yet another patch that may or may not break often), at least not in its current form. I think we can land this change in Nixpkgs with some additional community support and discussions but the current state of this PR is definitely not ready for the following reasons:
- We need more feedback/input from people that want to declaratively install extensions (how common is this use case, are there other/better alternatives, does the design fit, etc.)
- `CHROMIUM_EXTENSION_DIRECTORY` definitely needs to be documented (currently it's just a source-code change for insiders)
- The NixOS module should support it via the Chromium (etc.) wrapper.
- We already have `programs.chromium.extensions`. I've never used it though and didn't look at the implementation (but from a very brief glance it only seems to instruct Chromium to install extensions via the web store - based on their IDs and without the possibility of specifying a specific version). Can't we use that for ungoogled-chromium as well? And if not, what are the limitations? Is this change only required for ungoogled-chromium?
- We need someone to commit to maintaining that patch to ensure that we can keep it in Nixkpgs (not sure how fast Chromium ist updated in Guix and if they package beta and dev versions) - web browsers are super security critical so we certainly don't want to delay updates by waiting for updates to extra patches (I was already too slow for the last update due to other build issues).
