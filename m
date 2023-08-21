From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] glibc: Add a NIX_LD_SO_CACHE environment variable to glibc
Date: Mon, 21 Aug 2023 22:25:49 +0000
Message-ID: <248777.c1687132699@nixpkgs.nixlore.dev>
In-Reply-To: <248777@nixpkgs.nixlore.dev>
References: <248777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248777#issuecomment-1687132699
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please don't add any new ways for `getenv()` to influence library loading.

This PR *definitely* creates a trivial exploit, since you didn't add `NIX_LD_SO_CACHE` to `UNSECURE_ENVVARS` in `sysdeps/generic/unsecvars.h`.

Even if you do add it to that list, it is far from clear that it does not create other exploits.  We don't really have the resources to do this kind of analysis, and we would have to repeat the analysis on every glibc version bump.

Please don't add any new ways for `getenv()` to influence library loading.
