From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] floorp: init at 11.5.0
Date: Thu, 12 Oct 2023 15:58:51 +0000
Message-ID: <260246.c1759910224@nixpkgs.nixlore.dev>
In-Reply-To: <260246@nixpkgs.nixlore.dev>
References: <260246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260246#issuecomment-1759910224
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note that submitting a browser, a very sensitive program, incurs a certain maintenance cost. Building Firefox from source takes roughly an hour even on a beefy machine. And floorp seems to do multiple releases per month. Ideally you'd do some manual testing with a fresh profile (likely `floorp -P`) when the firefox base gets updated. Also note that the Firefox nixos test sometimes fails due to exceeding the fdlimit of the environment.

When there are security issues they should be fixed in a timely manner (<7 days) within nixpkgs. When we fall behind on maintenance we leave our users exposed. We require that browser updates are backported to the stable release branch.
