From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/thelounge: private -> public
Date: Tue, 20 Jul 2021 04:04:41 +0000
Message-ID: <129559.c883034260@nixpkgs.nixlore.dev>
In-Reply-To: <129559@nixpkgs.nixlore.dev>
References: <129559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129559#issuecomment-883034260
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Other than the incorrect `mkRemovedOptionModule` use, ~~looks technically correct here~~.

Though looking closely, #124262 used a different default to the `public` option. And I see that upstream [defaults to `false` since 2017](https://github.com/thelounge/thelounge/commit/cdbefd390544eac6c2edb3844dfd9170a8515165), which is 2 years before we added the module.

Additionally, as far as I understand it, the current `private` option actually never worked?

Given it never worked, changing from the default is likely to cause issues to current users using it as a private instance, since currently leaving this unconfigured gives them a private instance.

@rosegayming, any input?
