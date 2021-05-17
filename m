From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] clementine: fetchpatch to fix execution on wayland; some cleanup
Date: Mon, 17 May 2021 14:12:51 +0000
Message-ID: <121493.c842359084@nixpkgs.nixlore.dev>
In-Reply-To: <121493@nixpkgs.nixlore.dev>
References: <121493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121493#issuecomment-842359084
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This would move our clementine version from "release candidate" to "nightly" territory. I would prefer to avoid that if we can. Have you looked into the source of the error? Would your first commit (adding the missing dependencies) maybe fix it on its own?

If it does not take too long to test a build on your machine, you could also try to bisect the issue. You can clone the clementine project, start a bisect (the meaning of good/bad are exchanged here, so you might want to use different terms to avoid confusion) and simply use the revisions the bisection gives you to declare the `src` attribute. You could also replace the `src = ...` line to directly build from your local checkout.
