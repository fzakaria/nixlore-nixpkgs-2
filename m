From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zfs: reduce closure size
Date: Thu, 13 Mar 2025 00:37:36 +0000
Message-ID: <170460.c2719448301@nixpkgs.nixlore.dev>
In-Reply-To: <170460@nixpkgs.nixlore.dev>
References: <170460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170460#issuecomment-2719448301
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `environment.packages = [ pkgs.samba ];` will be needed, I believe.

That was my assumption. Personally, I don't like this idea. I prefer full features out of the box, and consider "add another package to your system packages" to be a bad UX. Regarding the purity, that doesn't bother me, but not meeting user's initial expectations of a built-in feature does concern me.

What if we add a boolean argument, allowing users who wish to shrink their closure the ability to override the default and disable samba? It could even select the `/run/current` path as this PR does, but without making it the default.
