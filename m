From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] python3Packages.tensorflow-probability: 0.8.0 -> 0.15.0
Date: Thu, 27 Jan 2022 13:15:38 +0000
Message-ID: <156027.c1023195742@nixpkgs.nixlore.dev>
In-Reply-To: <156027@nixpkgs.nixlore.dev>
References: <156027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156027#issuecomment-1023195742
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Looks like I should have used `NixOS:staging` as the base branch, right?

No, this PR rebuilds under 10 packages which means it goes to master.

> makes it build (and pass the activated tests) perfectly fine, but it's probably out of scope for this PR, so I'll mark `arviz` as broken.

If the fix is as simple as that and you only need to commit it, it is a waste of time to mark it broken now and unmark it later and then fix it. We can also throw that into this PR.

Also you want to to use postPatch to not break patches and substituteInPlace because it logs if there is no match.
```nix
postPhase = ''
  substituteInPlace requirements.txt \
    --replace- "typing_extensions>=3.7.4.3,<4" "typing_extensions>=3.7.4.3"
'';
```
