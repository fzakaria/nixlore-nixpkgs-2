From: "savyajha" <savyajha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python310Packages.cnvkit: Change to use pytest and build on current master
Date: Fri, 21 Jul 2023 17:44:35 +0000
Message-ID: <231118.c1646044092@nixpkgs.nixlore.dev>
In-Reply-To: <231118@nixpkgs.nixlore.dev>
References: <231118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231118#issuecomment-1646044092
X-GitHub-Login: savyajha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The PR which pinned the pomegranate had [this comment](https://github.com/etal/cnvkit/pull/789/files#r1193073820).
> 
> Since they seem to plan to include it upstream, how about patching it?

Fair enough, I'll have a look at it. At the same time, what I'm more worried about is the test in pomegranate which doesn't pass because drilling down into it shows that pomegranate isn't doing what it ought to be doing. If you've got the expertise @natsukium (and I'm genuinely asking because I do not have said expertise) would you be okay looking into that particular test?

Specifically, `test_categorical_exact` doesn't work because the expected value doesn't match what the test expects. This only happens on nixos, I cannot reproduce it on Fedora. It is specifically a problem with the function called `_categorical_exact`.
