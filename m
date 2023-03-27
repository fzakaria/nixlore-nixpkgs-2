From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] tree-wide: convert rust with git deps to importCargoLock
Date: Mon, 27 Mar 2023 22:32:51 +0000
Message-ID: <221716.c1485948867@nixpkgs.nixlore.dev>
In-Reply-To: <221716@nixpkgs.nixlore.dev>
References: <221716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221716#issuecomment-1485948867
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Noticed a spike averaging ~6.5 seconds in eval times at nixpkgs. On bisecting found:

Preceding commit to this PR:
* 2f0ff93fcff3f9675a7c6875742e7d16ad0d80a3 `Merge pull request #222585 from fabaff/yara-bump`
  - real	1m8,129s
    user	1m5,506s
    sys	0m2,620s

At this PR:
* f8cbc3c2811337e08b02c9113f01a0f70b900bf4 `tree-wide: convert rust with git deps to importCargoLock`
  - real	1m14,646s
    user	1m12,097s
    sys	0m2,546s

Command used for testing:
  - `time nix-env --query --available --out-path --file ./. > /dev/null`
