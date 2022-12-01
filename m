From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/types: addCheckDesc: init
Date: Thu, 01 Dec 2022 15:41:37 +0000
Message-ID: <166336.c1333958088@nixpkgs.nixlore.dev>
In-Reply-To: <166336@nixpkgs.nixlore.dev>
References: <166336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166336#issuecomment-1333958088
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The example is still an awful error message. Why would you want this?

    signed integer (with check: greater than or equal to 1000)

... if you could have

    integer of at least 1000

This way, you avoid
1. any references to the bit-wise representation of integers
2. the implementation detail that an extra check is performed
3. a conjunction (or)

I guess (1) and (3) could be fixed elsewhere, but (2) is introduced by this PR.

If the goal was to make type descriptions nicer, this is not the right solution.
