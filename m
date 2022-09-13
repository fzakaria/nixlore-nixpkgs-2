From: "the-argus" <the-argus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] chromium: added patch for declarative extension installation
Date: Tue, 13 Sep 2022 03:21:19 +0000
Message-ID: <188086.c1244847317@nixpkgs.nixlore.dev>
In-Reply-To: <188086@nixpkgs.nixlore.dev>
References: <188086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188086#issuecomment-1244847317
X-GitHub-Login: the-argus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>     * We need more feedback/input from people that want to declaratively install extensions (how common is this use case, are there other/better alternatives, does the design fit, etc.)

I really just made this patch for myself, based on the discussion so far I think I didn't properly consider the maintenance consequences. I'm going to look into michealadler's home manager configs, and see if this existing solution works for me. If so, I think moving it into a flake or a PR to home-manager would be better.

>     * `CHROMIUM_EXTENSION_DIRECTORY` definitely needs to be documented (currently it's just a source-code change for insiders)
>     * The NixOS module should support it via the Chromium (etc.) wrapper.

I am can provide both of these. Not going to until I've decided whether or not this PR is even necessary, though.

>     * We already have `programs.chromium.extensions`. I've never used it though and didn't look at the implementation (but from a very brief glance it only seems to instruct Chromium to install extensions via the web store - based on their IDs and without the possibility of specifying a specific version). Can't we use that for ungoogled-chromium as well? And if not, what are the limitations? Is this change only required for ungoogled-chromium?

No, ungoogled chromium cannot install extensions through the google web store interface, see (the ungoogled chromium faq)[https://ungoogled-software.github.io/ungoogled-chromium-wiki/faq#can-i-install-extensions-or-themes-from-the-chrome-webstore]. Basically what this means, as far as I could tell with my efforts, that it is very tedious to maintain the packaging of extensions.

>     * We need someone to commit to maintaining that patch to ensure that we can keep it in Nixkpgs (not sure how fast Chromium ist updated in Guix and if they package beta and dev versions) - web browsers are super security critical so we certainly don't want to delay updates by waiting for updates to extra patches (I was already too slow for the last update due to other build issues).

I would like to commit to this, but judging by my ten day late response, I might not be the best fit for the job.

@michaeladler Could you show me your home manager configurations? I am very curious how you've managed it.
