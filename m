From: "m1cr0man" <m1cr0man@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: acme: (Initial) Generation of multiple certs can be triggered concurrently, causing high system load
Date: Wed, 17 May 2023 22:33:22 +0000
Message-ID: <232505.c1552170147@nixpkgs.nixlore.dev>
In-Reply-To: <232505@nixpkgs.nixlore.dev>
References: <232505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/232505#issuecomment-1552170147
X-GitHub-Login: m1cr0man
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I feel this is more of a feature right now than a bug. Other than system load, there's no reason it can't run all these renewals at once after the first (infact allowing concurrent runs is the primary reason for that account target).

In the same vein as emilazy, I wouldn't be keen to add some sort of flock logic to the renewal process given how complex it already is. We recently [pushed back](https://github.com/NixOS/nixpkgs/pull/199033) on some other changes which would have increased complexity for minimal gain for the module.

I feel systemd resource control (CPUQuota) might be sufficient here too, and I would be willing to stretch to creating a systemd slice (or whatever would work) to encapsulate all the renewals so that they collectively share the same quota to prevent ballooning when you have _lots_ of certificates. This would need further investigation, I've personally never set up quotas like this before, but I have heard it is possible.
