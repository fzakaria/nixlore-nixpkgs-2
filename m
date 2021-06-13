From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firefox-unwrapped: fix drmSupport option
Date: Sun, 13 Jun 2021 20:44:26 +0000
Message-ID: <109133.c860267792@nixpkgs.nixlore.dev>
In-Reply-To: <109133@nixpkgs.nixlore.dev>
References: <109133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109133#issuecomment-860267792
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I assume this means that if a user had previously enabled DRM, updating Firefox to one built with drmSupport set to false wouldn’t suddenly disable it for them. On the other hand, it would also remove the UI that would allow them to turn it off.

Can you verify that assumption? If not, I can maybe look into how Firefox actually behaves when this changes, soonish.

> I wonder if there might be a middle ground here — what if we make drmSupport mean “does Firefox prompt the user to install Widevine?”. We could then leave the checkbox in about:preferences enabled, but disable the prompt when a website tries to use DRM. That way, we wouldn’t be artificially complicating enabling DRM for a user that wants to succumb to it, but Firefox wouldn’t be going out of its way to tell them to do it either.

That sounds like it might be a reasonable option, yes. How would we implement that?

Also, maybe some of the people maintaining Firefox now (that's @mweinelt and @lovesegfault) have some input on this.
