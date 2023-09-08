From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.scipy: disable failing tests on aarch64-darwin
Date: Fri, 08 Sep 2023 11:49:22 +0000
Message-ID: <253531.c1711546273@nixpkgs.nixlore.dev>
In-Reply-To: <253531@nixpkgs.nixlore.dev>
References: <253531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253531#issuecomment-1711546273
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OK I tested your changes as well and they seem fine - I enabled the `disabledTests` attribute for all platforms to make sure the `scipy.test` command works with it as well.

However, Reading the code once more made me think that in general (both here and in `pytest-check-hook.sh` we don't need that Bash code to generate the `-k ...` arguments, but we can do that with Nix... That's out of scope for this PR however.
