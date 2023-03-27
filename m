From: "apfelkuchen6" <apfelkuchen6@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] texlive: use version info from tlpdb instead of hardcoding
Date: Mon, 27 Mar 2023 20:44:53 +0000
Message-ID: <206763.c1485838072@nixpkgs.nixlore.dev>
In-Reply-To: <206763@nixpkgs.nixlore.dev>
References: <206763@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206763#issuecomment-1485838072
X-GitHub-Login: apfelkuchen6
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> If the po4a changes reduces the number of rebuilds substantially, I'd rather wait. Staging fails more often than master and makes it harder to trust we are not slipping in typos.

After the po4a change, texlive changes should only cause [513 rebuilds](https://gist.github.com/GrahamcOfBorg/d0b1c8716ba2e1388734cecf332cf0c8), (~120 per platform), and at first glance most of them appear to be reasonable. Many of the remaining "unclear" ones appear to originate from PARI/GP, which generates its documentation with tex.

513 rebuilds in total should be good enough to target master directly, I think. #223303 has orange ofborg labels.
