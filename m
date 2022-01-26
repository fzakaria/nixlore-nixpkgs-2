From: "simeoncarstens" <simeoncarstens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] python3Packages.tensorflow-probability: 0.8.0 -> 0.15.0
Date: Wed, 26 Jan 2022 14:51:07 +0000
Message-ID: <156027.c1022270863@nixpkgs.nixlore.dev>
In-Reply-To: <156027@nixpkgs.nixlore.dev>
References: <156027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156027#issuecomment-1022270863
X-GitHub-Login: simeoncarstens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since the merging of #154708, building `arviz` fails, via #152660. Looks like I should have used `NixOS:staging` as the base branch, right?
Anyways, `arviz` 0.11.4 pins `typing_extensions>=3.7.4.3,<4`. In the next release, this is not the case anymore (https://github.com/arviz-devs/arviz/pull/1948). I'm not sure what the protocol is - a simple
```nix
patchPhase = ''
  sed -i "s#typing_extensions>=3.7.4.3,<4#typing_extensions>=3.7.4.3#" requirements.txt
'';
```
makes it build (and pass the activated tests) perfectly fine, but it's probably out of scope for this PR, so I'll mark `arviz` as broken.
