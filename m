From: "est31" <est31@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Add avif support to KDE
Date: Sun, 06 Jun 2021 19:53:02 +0000
Message-ID: <125920.c855453235@nixpkgs.nixlore.dev>
In-Reply-To: <125920@nixpkgs.nixlore.dev>
References: <125920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/125920#issuecomment-855453235
X-GitHub-Login: est31
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've looked a bit into the question of updating shared-mime-info. An update to 2.1 needed some adjustments to accommodate for the meson migration and a backport of a patch to not hit the internet during build. After that the package built but there was a test failure in one of the dependents... When I backported the AVIF patch for 1.13.1, I realized that basically everything depends on shared-mime-info. I eventually ran out of disk space during the build. I think that waiting for a regular update of shared-mime-info would be best.
