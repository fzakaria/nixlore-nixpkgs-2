From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [RFC 140] Simple package paths, part 1b: Enabling the directory structure
Date: Tue, 18 Jul 2023 19:35:07 +0000
Message-ID: <237439.c1640889465@nixpkgs.nixlore.dev>
In-Reply-To: <237439@nixpkgs.nixlore.dev>
References: <237439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237439#issuecomment-1640889465
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@piegamesde The estimate by @oxij is actually very accurate, it's close to the benchmark results I got, see [here](https://github.com/NixOS/nixpkgs/pull/237439/files#diff-c2d9776877bdbfe99d12936253c6457472358e40f484120d5546b841ca8c6070R97) (I should add to this PR that I performed that benchmark with all top-level attributes added to `pkgs/by-name`).

But yeah agreed with @roberth and @piegamesde here, the cost of having to maintain an auto-generated file by far outweighs the slightly decreased performance. But I do appreciate @oxij's general concern for performance, we should definitely take a closer look at performance for the second PR, which will do the big migration: https://github.com/NixOS/nixpkgs/pull/211832.

However I have effectively 0 concerns about performance, it's a one-time computation that takes 7MB and 15ms, which is insignificant compared to the resources most Nix evaluations require. But yes, let's optimise where we can, small savings add up. I think the best solution to improve performance would be to add a Nix builtin though, then we can have the cake and eat it too :)
