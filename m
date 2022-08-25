From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] shutdown: Protect system from make-initrd-ng
Date: Thu, 25 Aug 2022 23:12:07 +0000
Message-ID: <185085.r1086202461@nixpkgs.nixlore.dev>
In-Reply-To: <185085@nixpkgs.nixlore.dev>
References: <185085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185085#pullrequestreview-1086202461
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

looks good in principle, but keeping a mount unit around for shutdown feels like it could (in rare circumstances) turn into a bit of a footgun. could we do this by *always* mounting a tmpfs over (the possibly pre-existing) `/run/initrams` in pre-start script instead?

admittedly this turning into a problem is probably unlikely enough to not care.

Reviewed-by: pennae <pennae@users.noreply.github.com>
