From: "martinetd" <martinetd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] systemd-confinement: Fix with services using restrictive UMasks
Date: Tue, 30 Nov 2021 03:08:55 +0000
Message-ID: <147639.c982240832@nixpkgs.nixlore.dev>
In-Reply-To: <147639@nixpkgs.nixlore.dev>
References: <147639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147639#issuecomment-982240832
X-GitHub-Login: martinetd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks!
I personally think just a warning and letting the user deal with it would probably be enough (this isn't a regression, so the main takeaway would be avoiding people wasting time figuring out why service doesn't start and let them deal with either workaround (lower umask to xxx6 or tmpfs mounts)), but if upstream would be willing to backport it I agree it's simpler.

I've glanced at the PR and most of it is just adding a new macro and using it, but the actual code change only added a umask()+cleanup call in two places so it's actually much a smaller change than I thought it was. Let's see how it goes.
