From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] chromium,ungoogled-chromium,chromedriver: 117.0.5938.149 -> 118.0.5993.70
Date: Sun, 15 Oct 2023 16:38:53 +0000
Message-ID: <260783.c1763442616@nixpkgs.nixlore.dev>
In-Reply-To: <260783@nixpkgs.nixlore.dev>
References: <260783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260783#issuecomment-1763442616
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The tarball vendors a lot of stuff, which we simply don't use.
E.g. the whole rustc (if I understood @networkException correctly).

Additionally, it is to be expected that this tarball will grow even further each release.

We will need to resolve this properly in the long-term.
Maybe fetching the git repo instead of that random tarball.

In the worst case, as an immediate mesure, if deleting a bunch of unused vendor stuff does not work, I would look into recompressing and/or splitting it.

I don't think raising the global limit is the right call -- at least rn.
