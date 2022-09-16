From: "sbruder" <sbruder@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] peertube: fix with openssl 3
Date: Fri, 16 Sep 2022 14:01:57 +0000
Message-ID: <191494.c1249403558@nixpkgs.nixlore.dev>
In-Reply-To: <191494@nixpkgs.nixlore.dev>
References: <191494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191494#issuecomment-1249403558
X-GitHub-Login: sbruder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Right, we should avoid adding large files where it is possible. Do you have any idea what other solution could be used? One approach could be to patch the source and copy only the lockfile to $out in a `runCommand` derivation, though I don’t know if that is preferred. Also, quite a number of other packages seem to include a yarn lock file and this one will be removed with the next version upgrade anyway, so it might not be that problematic.
