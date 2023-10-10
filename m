From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] garage_0_7: drop, garage_0_9: init at 0.9.0
Date: Tue, 10 Oct 2023 19:45:45 +0000
Message-ID: <260255.c1756117482@nixpkgs.nixlore.dev>
In-Reply-To: <260255@nixpkgs.nixlore.dev>
References: <260255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260255#issuecomment-1756117482
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`single_node # Error: Internal error: The storage capacity of he cluster is to small. It is impossible to store partitions of size 1.`

This is likely due to

> Capacity values are now in actual byte units. The translation from the old layout will assign 1 capacity = 1Gb by default

Probably need more space here https://github.com/NixOS/nixpkgs/blob/67b6b5dc68f9eccd953d33a1d72e2e32b3fa838e/nixos/tests/garage/default.nix#L42
