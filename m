From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.aioeagle: init at 1.1.0, python3Packages.ueagle: init at 0.0.2
Date: Fri, 10 Sep 2021 09:27:52 +0000
Message-ID: <136936.c916766109@nixpkgs.nixlore.dev>
In-Reply-To: <136936@nixpkgs.nixlore.dev>
References: <136936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136936#issuecomment-916766109
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Why not separate into 2 PRs?

Would have been possible to split into two PR but as both will be required for Home Assistant. So I decided to keep them together.

If all requirements for an integration are combined then we can enable the tests in Home Assistant and update `component-packages.nix`. 

```nix
   "rainforest_eagle" = ps: with ps; [ ]; # missing inputs: aioeagle uEagle
```

This helps to minimize the merge conflicts and allow easier cherry-picking if needed.

> Why isn't aioeagle added to python-packages.nix?

That change is indeed missing.
