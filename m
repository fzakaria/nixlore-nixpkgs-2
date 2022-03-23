From: "tylerlevine" <tylerlevine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Slack fails to install on Mac OS Monterey
Date: Wed, 23 Mar 2022 00:45:57 +0000
Message-ID: <163643.c1075792009@nixpkgs.nixlore.dev>
In-Reply-To: <163643@nixpkgs.nixlore.dev>
References: <163643@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/163643#issuecomment-1075792009
X-GitHub-Login: tylerlevine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Can you make a pr fixing it? I can merge.

I made a commit to do that in my fork here: https://github.com/tylerlevine/nixpkgs/commit/01508b40a26fde523c37042300f47bd6c79f20fd

However it still fails during the `installPhase`, this time with `defaults[2342:1734766] Could not write domain com.tinyspeck.slackmacgap; exiting`. This was also reported in https://github.com/NixOS/nixpkgs/pull/125051 but only on `aarch64`. However it seems the same issue is also present on `x86_64` and I'm not sure where to go from here on fixing it. I can run the same command from my terminal successfully. Is there anything different about running `/usr/bin/defaults` during the `installPhase` that might cause this?
