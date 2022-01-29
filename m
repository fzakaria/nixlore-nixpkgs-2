From: "c00w" <c00w@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Except from https://tip.golang.org/doc/go1.17
Date: Sat, 29 Jan 2022 03:01:00 +0000
Message-ID: <144667.c1024817530@nixpkgs.nixlore.dev>
In-Reply-To: <144667@nixpkgs.nixlore.dev>
References: <144667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/144667#issuecomment-1024817530
X-GitHub-Login: c00w
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah - Regenning the hashes isn't that hard - I'm going to confirm they're stable, and then stack a PR using the infra I used for the og hashes.

Walking through the cases

## Case 1
vendorSha256 = null
Fine - no vendoring happens
## Case 2
Go 1.16 to 1.17, go.mod not go1.17
No module change - testcase clipman.
## Case 3
go 1.16 to go1.17, go.mod is go1.17
