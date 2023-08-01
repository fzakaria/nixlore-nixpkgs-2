From: "m1cr0man" <m1cr0man@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/security/acme: limit concurrent certificate generations
Date: Tue, 01 Aug 2023 23:55:38 +0000
Message-ID: <244511.c1661258661@nixpkgs.nixlore.dev>
In-Reply-To: <244511@nixpkgs.nixlore.dev>
References: <244511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244511#issuecomment-1661258661
X-GitHub-Login: m1cr0man
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry for the delay. I finally got around to trying out using Systemd After= dependencies, and sure enough it works as expected :) This results in very minimal changes to the module. I also added a test case to the test suite to validate that it works (and I validated the test conditions also by intentionally breaking it... reliable testing is hard sometimes). Can you check out #246665 and let me know what you think?

An obvious difference here is that After dependencies only apply if/when the services are queued at the same time. This is only true during configuration activation, as they would otherwise be randomly scheduled by our timer service which should naturally disperse the renewals over the configured periods of time. I also didn't scope in the selfsigned service since I feel the ConditionPathExists does a sufficient job to prevent any unwanted system load unless you add a crazy amount of brand-new certs in a single activation.
