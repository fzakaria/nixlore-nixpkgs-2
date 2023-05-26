From: "NetaliDev" <NetaliDev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] oxidized: 0.26.3 -> 0.29.1
Date: Fri, 26 May 2023 08:36:23 +0000
Message-ID: <234001.c1564017841@nixpkgs.nixlore.dev>
In-Reply-To: <234001@nixpkgs.nixlore.dev>
References: <234001@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234001#issuecomment-1564017841
X-GitHub-Login: NetaliDev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just recognized that the `oxidized-script` and `oxidized-web` executables are broken at the moment (also on current unstable and release-22.11). This has the following reasons:

- The name of the `oxidized-script` executable is `oxs` and because of that, it currently is a broken symlink.
- `oxidized-web` does not provide a executable at all, it is just a library used by `oxidized` itself.

I try to figure out a solution. Until then, this PR is a draft.
