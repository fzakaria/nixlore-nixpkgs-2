From: "m1cr0man" <m1cr0man@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ACME needs to check revocation for unexpired certificates.
Date: Sat, 10 Jul 2021 13:24:07 +0000
Message-ID: <129838.c877637435@nixpkgs.nixlore.dev>
In-Reply-To: <129838@nixpkgs.nixlore.dev>
References: <129838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/129838#issuecomment-877637435
X-GitHub-Login: m1cr0man
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I wonder if we could call Lego, and ignore failures if the cert still has expiry time left. That isn't optimal but maybe is good enough? It may be worth reaching out to the Lego devs and seeing if there is some sort of different error code for transient conditions like this.

Honestly I'm quite a fan of this idea! Why worry about cert failures pre-validMinDays? But yes it would be nice if lego could do this itself (via a flag) or returned a different error code.

> I'll also look more into the service ordering. It seems like there should be a way to strongly bind to the DNS service. But maybe this isn't possible through a target and it would still result in the acme service being killed which would need to be handled somewhat gracefully.

If you find a solution to that one please update #106862 :) my last comment there has some thoughts on the matter. I did explore the dependency options quite thoroughly at the time but couldn't find a good match for our requirements.
