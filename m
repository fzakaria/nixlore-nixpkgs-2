From: "c00w" <c00w@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Problematic behavior of `buildGoModule` in conjunction with `vendorSha256`
Date: Thu, 11 Jun 2020 02:07:43 +0000
Message-ID: <89310.c642362044@nixpkgs.nixlore.dev>
In-Reply-To: <89310@nixpkgs.nixlore.dev>
References: <89310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/89310#issuecomment-642362044
X-GitHub-Login: c00w
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Can you elaborate this, please? Can't you patch e.g. the go.mod of a repo for modifications? Or are you explicitly talking about sources within vendor/? (fair point then - didn't know that).

No one patched the results of downloading go modules because it was ... hard enough to be functionally impossible without writing code. We also had a gloriously hard time making it deterministic (I think it took 3 passes and an upstream go issue).

People are patching the sources within vendor, which is great :) I should probably do a review of people using this besides me, to see what they're doing.
